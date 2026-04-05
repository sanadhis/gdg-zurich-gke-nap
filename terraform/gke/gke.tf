module "gke_cluster" {
  source = "./cluster"

  cluster_name                          = local.gke_cluster_name
  project_id                            = var.project_id
  project_region                        = var.project_region
  network                               = module.vpc.network.self_link
  subnetwork                            = module.vpc.subnetwork_private.self_link
  cluster_pods_secondary_range_name     = module.vpc.pods_cidr_range_name
  cluster_services_secondary_range_name = module.vpc.services_cidr_range_name

  # When creating a private cluster, the 'master_ipv4_cidr_block' has to be defined and the size must be /28
  # This can't overlap with IPs in cluster network
  master_ipv4_cidr_block = "10.30.255.208/28"

  # Default blocks access to the cluster from outside Google Cloud,
  # but here we add exception list
  master_authorized_networks_config = [
    {
      cidr_blocks = [
        {
          cidr_block   = var.local_public_ipv4_ip
          display_name = "from_local"
        }
      ]
    },
  ]

  deletion_protection = false
}

module "gke_default_node_pool" {
  source       = "./node-pool"
  cluster_name = module.gke_cluster.name

  pool_name             = "default"
  project_id            = var.project_id
  project_region        = var.project_region
  disk_key              = module.gke_cluster.kubernetes_disk_key
  network               = module.vpc.network.self_link
  network_tag           = module.gke_cluster.network_tag
  machine_type          = "e2-standard-2"
  pool_max_nodes        = 1
  pool_min_nodes        = 1
  service_account_email = module.gke_cluster.kubernetes_serviceaccount
}

module "gke_cpu_heavy_node_pool" {
  source       = "./node-pool"
  cluster_name = module.gke_cluster.name

  pool_name             = "cpu-heavy"
  project_id            = var.project_id
  project_region        = var.project_region
  disk_key              = module.gke_cluster.kubernetes_disk_key
  network               = module.vpc.network.self_link
  network_tag           = module.gke_cluster.network_tag
  machine_type          = "n2-standard-2"
  pool_max_nodes        = 2
  pool_min_nodes        = 1
  service_account_email = module.gke_cluster.kubernetes_serviceaccount

  taints = [
    {
      effect = "NO_SCHEDULE"
      key    = "sanadhis.com/cpu-heavy"
      value  = "true"
    }
  ]
}
