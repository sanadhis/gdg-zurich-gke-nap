resource "google_compute_firewall" "iap" {
  name        = "k8s-${var.cluster_name}-${var.pool_name}-ssh-from-iap"
  description = "Allow SSH access from Google Identity-Aware proxy"
  network     = var.network

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  target_tags   = [var.network_tag]
  source_ranges = local.gcp_iap_cidr_ranges
}
