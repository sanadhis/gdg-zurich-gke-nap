resource "google_compute_router" "this" {
  name    = var.vpc_name
  network = google_compute_network.this.self_link
}

resource "google_compute_address" "nat_external" {
  count       = var.nat_ip_count
  name        = "${var.nat_name_prefix}nat-external-${count.index}"
  description = "An external IP address that will be used for NAT"
}

resource "google_compute_router_nat" "this" {
  name   = google_compute_router.this.name
  router = google_compute_router.this.name
  region = google_compute_router.this.region

  # We allocate a bunch of external IP addresses
  nat_ip_allocate_option = "MANUAL_ONLY"
  nat_ips                = google_compute_address.nat_external[*].self_link
  min_ports_per_vm       = var.nat_min_ports_per_vm

  tcp_transitory_idle_timeout_sec = 60 # same as LBs timeout on AWS to be compatible

  # Only use NAT for the primary IP range of the private subnet (we don't use the secondary IP range yet)
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"
  subnetwork {
    name                    = google_compute_subnetwork.private.self_link
    source_ip_ranges_to_nat = ["PRIMARY_IP_RANGE"]
  }

  log_config {
    enable = true
    filter = "ERRORS_ONLY"
  }
}
