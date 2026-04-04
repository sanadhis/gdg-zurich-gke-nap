resource "google_compute_firewall" "master_access" {
  count = length(var.master_allowed_ports_on_cluster) > 0 ? 1 : 0

  name    = "${var.cluster_name}-node-port-access"
  network = var.network

  target_tags = [
    "kube-${var.cluster_name}-node"
  ]

  source_ranges = [
    var.master_ipv4_cidr_block
  ]

  allow {
    protocol = "tcp"
    ports    = var.master_allowed_ports_on_cluster
  }
}
