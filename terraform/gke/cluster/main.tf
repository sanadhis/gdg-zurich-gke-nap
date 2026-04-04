locals {
  min_kubernetes_version = var.kubernetes_version != "latest" ? var.kubernetes_version : null
  release_channel        = var.release_channel
  network_tag            = "kube-${var.cluster_name}-node"
}

resource "google_container_cluster" "cluster" {
  provider    = google-beta
  name        = var.cluster_name
  description = var.description

  project    = var.project_id
  location   = var.project_region
  network    = var.network
  subnetwork = var.subnetwork

  logging_service    = var.logging_service
  monitoring_service = var.monitoring_service
  min_master_version = local.min_kubernetes_version

  # "default node pool" is a special node pool that is created together with the cluster. By setting `remove_default_node_pool = true`, we can remove it after cluster creation and avoid having an extra node pool.
  # This is especially relevant for NAP clusters, where the node pools are managed by GCP and not Terraform.
  remove_default_node_pool = true
  initial_node_count       = 1

  release_channel {
    channel = local.release_channel
  }

  maintenance_policy {
    daily_maintenance_window {
      start_time = var.maintenance_start_time
    }
    dynamic "maintenance_exclusion" {
      for_each = var.disable_minor_upgrades && var.release_channel != "UNSPECIFIED" ? [1] : []
      content {
        exclusion_name = "No minor upgrades"
        start_time     = "2019-01-01T00:00:00Z"
        end_time       = "2030-04-10T00:00:00Z"
        exclusion_options {
          scope = "NO_MINOR_UPGRADES"
        }
      }
    }
  }

  node_config {
    service_account   = google_service_account.kubernetes_service_account.email
    image_type        = var.image_type
    boot_disk_kms_key = google_kms_crypto_key.kubernetes_disk.id
  }

  enable_intranode_visibility = var.enable_intranode_visibility
  ip_allocation_policy {
    // Provide the range
    cluster_secondary_range_name  = var.cluster_pods_secondary_range_name
    services_secondary_range_name = var.cluster_services_secondary_range_name
  }

  # Control access to the cluster
  # See https://cloud.google.com/kubernetes-engine/docs/how-to/private-clusters
  private_cluster_config {
    enable_private_endpoint = var.disable_public_endpoint
    enable_private_nodes    = var.enable_private_nodes
    master_ipv4_cidr_block  = var.master_ipv4_cidr_block
  }

  network_policy {
    enabled  = var.enable_network_policy
    provider = var.network_policy_provider
  }

  master_auth {
    client_certificate_config {
      issue_client_certificate = false
    }
  }

  dynamic "master_authorized_networks_config" {
    for_each = var.master_authorized_networks_config
    content {
      dynamic "cidr_blocks" {
        for_each = lookup(master_authorized_networks_config.value, "cidr_blocks", [])
        content {
          cidr_block   = cidr_blocks.value.cidr_block
          display_name = lookup(cidr_blocks.value, "display_name", null)
        }
      }
    }
  }

  # See https://cloud.google.com/kubernetes-engine/docs/how-to/role-based-access-control#google-groups-for-gke
  dynamic "authenticator_groups_config" {
    for_each = var.gsuite_domain_name != null ? toset([var.gsuite_domain_name]) : []

    content {
      security_group = "gke-security-groups@${authenticator_groups_config.value}"
    }
  }

  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }

  database_encryption {
    state    = "ENCRYPTED"
    key_name = google_kms_crypto_key.kubernetes_disk.id
  }

  enable_shielded_nodes = var.shielded_nodes

  cluster_autoscaling {
    enabled = true
    resource_limits {
      # approximate total number of nodes per region, 3 zones, default 4 cpu per machine, times 2 for extra capacity
      maximum       = var.nap_max_nodes_per_zone * 3 * var.nap_max_cpu_per_node * 2
      resource_type = "cpu"
    }
    resource_limits {
      # approximate total number of nodes per region, 3 zones, default 16 GB memory per machine, times 2 for extra capacity
      maximum       = var.nap_max_nodes_per_zone * 3 * var.nap_max_memory_per_node * 2
      resource_type = "memory"
    }
    autoscaling_profile = var.nap_autoscaling_profile
    auto_provisioning_defaults {
      disk_size       = var.nap_disk_size
      disk_type       = var.nap_disk_type
      service_account = google_service_account.kubernetes_service_account.email
      upgrade_settings {
        strategy  = "SURGE"
        max_surge = 1
      }
      management {
        auto_repair  = true
        auto_upgrade = true
      }
    }
    default_compute_class_enabled = var.nap_enable_default_compute_class
  }

  # To allow SSH access from Google Identity-Aware proxy for NAP-created K8s nodes
  node_pool_auto_config {
    network_tags {
      tags = [
        local.network_tag
      ]
    }
  }

  vertical_pod_autoscaling {
    enabled = var.vertical_pod_autoscaling
  }

  addons_config {
    http_load_balancing {
      disabled = !var.http_load_balancing
    }

    horizontal_pod_autoscaling {
      disabled = !var.horizontal_pod_autoscaling
    }

    network_policy_config {
      disabled = !var.enable_network_policy
    }

    istio_config {
      disabled = !var.enable_istio
      auth     = "AUTH_MUTUAL_TLS"
    }

    dns_cache_config {
      enabled = var.enable_node_local_dns_cache
    }
  }

  deletion_protection = var.deletion_protection

  lifecycle {
    ignore_changes = [
      # Since we provide `remove_default_node_pool = true`, any changes to the `node_config` should be ignored.
      node_config,
    ]
  }

  depends_on = [
    google_project_service.container_service,
    google_kms_crypto_key_iam_member.kubernetes_service_account_kmsbind,
    google_kms_crypto_key_iam_member.kubernetes_disk_container_robot,
    google_kms_crypto_key_iam_member.kubernetes_disk_compute_system
  ]
}
