locals {
  private_ip_cidr_range = coalesce(var.private_ip_cidr_range, try(cidrsubnet(var.vpc_cidr, 2, 0), null))
  # 10.x.0.0/18 - 16382 IPs
  public_ip_cidr_range = coalesce(var.public_ip_cidr_range, try(cidrsubnet(var.vpc_cidr, 3, 2), null))
  # 10.x.64.0/19 - 8190 IPs
  proxy_ip_cidr_range = coalesce(var.proxy_ip_cidr_range, try(cidrsubnet(var.vpc_cidr, 3, 3), null))
  # 10.x.96.0/19 - 8190 IPs

  pods_cidr_range = coalesce(var.pods_cidr_range, try(cidrsubnet(var.k8s_cidr, 2, 0), null))
  # 10.x.0.0/18 - 16382 IPs
  services_cidr_range = coalesce(var.services_cidr_range, try(cidrsubnet(var.k8s_cidr, 2, 1), null))
  # 10.x.64.0/18 - 16382 IPs

  peering_google_services_ip_cidr_range = coalesce(var.peering_google_services_ip_cidr_range, try(cidrsubnet(var.vpc_cidr, 4, 8), null))
  # 10.x.128.0/20 - 4094 IPs

  ip_ranges = {
    pod : {
      name : var.pods_cidr_range_name,
      range : local.pods_cidr_range
    },
    svc : {
      name : var.services_cidr_range_name,
      range : local.services_cidr_range
    }
  }

  secondary_ip_ranges = var.create_secondary_ip_ranges ? merge(local.ip_ranges, var.extra_ip_ranges) : {}
}

resource "google_compute_network" "this" {
  auto_create_subnetworks = false
  # This option will leave the default internet route 0.0.0.0/0
  delete_default_routes_on_create = false
  name                            = var.vpc_name
  project                         = var.project_id
  routing_mode                    = "REGIONAL"
}

resource "google_compute_subnetwork" "private" {
  ip_cidr_range            = local.private_ip_cidr_range
  name                     = var.subnetwork_private_name
  network                  = google_compute_network.this.self_link
  private_ip_google_access = true
  project                  = var.project_id
  region                   = var.project_region

  dynamic "secondary_ip_range" {
    for_each = local.secondary_ip_ranges
    content {
      range_name    = secondary_ip_range.value.name
      ip_cidr_range = secondary_ip_range.value.range
    }
  }
}

resource "google_compute_subnetwork" "public" {
  ip_cidr_range            = local.public_ip_cidr_range
  name                     = var.subnetwork_public_name
  network                  = google_compute_network.this.self_link
  private_ip_google_access = false
  project                  = var.project_id
  region                   = var.project_region
}

resource "google_compute_subnetwork" "proxy_subnet" {
  count         = var.create_proxy_subnet ? 1 : 0
  name          = var.subnetwork_proxy_name
  ip_cidr_range = local.proxy_ip_cidr_range
  region        = var.project_region
  purpose       = "REGIONAL_MANAGED_PROXY"
  role          = "ACTIVE"
  network       = google_compute_network.this.id
}
