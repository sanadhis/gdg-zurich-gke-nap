resource "google_compute_global_address" "google_services" {
  name          = var.compute_global_address_name
  purpose       = "VPC_PEERING"
  address_type  = "INTERNAL"
  address       = split("/", local.peering_google_services_ip_cidr_range)[0]
  prefix_length = tonumber(split("/", local.peering_google_services_ip_cidr_range)[1])
  network       = google_compute_network.this.self_link
}

resource "google_service_networking_connection" "this" {
  network                 = google_compute_network.this.self_link
  service                 = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [google_compute_global_address.google_services.name]

  depends_on = [google_project_service.servicenetworking]
}