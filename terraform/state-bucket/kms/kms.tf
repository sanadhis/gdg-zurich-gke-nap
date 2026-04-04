resource "google_kms_key_ring" "generic" {
  name     = "generic"
  project  = var.project_id
  location = var.project_region

  depends_on = [google_project_service.cloudkms]
}

resource "google_kms_crypto_key" "bucket" {
  name            = "bucket"
  key_ring        = google_kms_key_ring.generic.id
  rotation_period = "7776000s" # 90 days
  version_template {
    algorithm        = var.key_algorithm
    protection_level = var.key_protection_level
  }

  lifecycle {
    prevent_destroy = false
  }
}
