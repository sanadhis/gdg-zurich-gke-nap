resource "google_compute_firewall" "proxy" {
  count       = var.create_proxy_subnet ? 1 : 0
  name        = var.compute_firewall_name
  description = "Allow connections from the load balancer proxies in the proxy-only subnet to the pod listening port"
  project     = var.project_id
  network     = google_compute_network.this.self_link

  source_ranges = [google_compute_subnetwork.proxy_subnet[0].ip_cidr_range]

  allow {
    # not specifying port to allow to target any pod
    protocol = "tcp"
  }
}