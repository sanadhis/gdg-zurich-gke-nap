locals {
  # This value comes from https://cloud.google.com/iap/docs/using-tcp-forwarding
  gcp_iap_cidr_ranges = ["35.235.240.0/20"]
}

resource "google_container_node_pool" "node-pool" {
  provider           = google
  name               = var.pool_name
  cluster            = var.cluster_name
  project            = var.project_id
  location           = var.project_region
  node_locations     = var.node_locations
  initial_node_count = var.initial_node_count

  autoscaling {
    min_node_count  = var.pool_min_nodes
    max_node_count  = var.pool_max_nodes
    location_policy = var.location_policy
  }

  management {
    auto_repair  = var.enable_auto_repair
    auto_upgrade = var.enable_auto_upgrade
  }

  upgrade_settings {
    max_surge       = var.upgrade_max_surge
    max_unavailable = var.upgrade_max_unavailable
  }

  node_config {
    image_type   = var.image_type
    machine_type = var.machine_type

    labels = merge({
      type                             = coalesce(var.node_type, var.pool_name)
      "cloud.google.com/compute-class" = coalesce(var.node_type, var.pool_name)
    }, var.extra_node_labels_map)

    # See https://github.com/gruntwork-io/terraform-google-network/tree/master/modules/vpc-network#access-tier
    tags = compact([
      var.network_tag
    ])

    disk_size_gb      = var.disk_size_gb
    disk_type         = var.disk_type
    boot_disk_kms_key = var.disk_key
    preemptible       = var.preemptible

    service_account = var.service_account_email

    oauth_scopes = [
      "https://www.googleapis.com/auth/logging.write",
      "https://www.googleapis.com/auth/monitoring",
    ]

    workload_metadata_config {
      mode = "GKE_METADATA"
    }

    dynamic "taint" {
      for_each = var.taints
      content {
        key    = taint.value["key"]
        value  = taint.value["value"]
        effect = taint.value["effect"]
      }
    }

    dynamic "linux_node_config" {
      for_each = var.linux_node_config != null ? toset(["1"]) : toset([])
      content {
        cgroup_mode = var.linux_node_config.cgroup_mode
        sysctls     = var.linux_node_config.sysctls
      }
    }
  }

  timeouts {
    create = "30m"
    update = "30m"
    delete = "30m"
  }

  lifecycle {
    ignore_changes = [
      initial_node_count,
      node_config,
    ]
  }
}
