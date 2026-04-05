resource "google_kms_key_ring" "kubernetes" {
  name     = "kubernetes-disk"
  project  = var.project_id
  location = var.project_region
}

resource "google_kms_crypto_key" "kubernetes_disk" {
  name     = var.disk_key_name
  key_ring = google_kms_key_ring.kubernetes.id

  destroy_scheduled_duration = "86400s"    # Schedule key destruction after 1 day to allow for recovery if needed
  rotation_period            = "31536000s" # 1 year

  version_template {
    algorithm        = var.key_algorithm
    protection_level = var.key_protection_level
  }
}
