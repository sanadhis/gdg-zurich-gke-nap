output "network" {
  value = google_compute_network.this
}

output "subnetwork_private" {
  value = google_compute_subnetwork.private
}

output "subnetwork_public" {
  value = google_compute_subnetwork.public
}

output "subnetwork_proxy" {
  value = var.create_proxy_subnet ? google_compute_subnetwork.proxy_subnet : null
}

output "pods_cidr_range_name" {
  value = var.pods_cidr_range_name
}

output "pods_cidr_range" {
  value = local.pods_cidr_range
}

output "services_cidr_range_name" {
  value = var.services_cidr_range_name
}

output "services_cidr_range" {
  value = local.services_cidr_range
}

output "service_network" {
  value = google_service_networking_connection.this.id
}

output "vpc_cidr" {
  value = var.vpc_cidr
}
