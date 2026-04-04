resource "google_service_account" "kubernetes_service_account" {
  account_id = var.service_account_id
  project    = var.project_id
}

resource "google_project_iam_member" "kubernetes_service_account_stackdriver_logwriter" {
  project = var.project_id
  role    = "roles/logging.logWriter"
  member  = "serviceAccount:${google_service_account.kubernetes_service_account.email}"
}

resource "google_project_iam_member" "kubernetes_service_account_stackdriver_metricwriter" {
  project = var.project_id
  role    = "roles/monitoring.metricWriter"
  member  = "serviceAccount:${google_service_account.kubernetes_service_account.email}"
}

resource "google_kms_crypto_key_iam_member" "kubernetes_service_account_kmsbind" {
  crypto_key_id = google_kms_crypto_key.kubernetes_disk.id
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member        = "serviceAccount:${google_service_account.kubernetes_service_account.email}"
}

resource "google_kms_crypto_key_iam_member" "kubernetes_disk_container_robot" {
  crypto_key_id = google_kms_crypto_key.kubernetes_disk.id
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member        = "serviceAccount:service-${data.google_project.project.number}@container-engine-robot.iam.gserviceaccount.com"
}

resource "google_kms_crypto_key_iam_member" "kubernetes_disk_compute_system" {
  crypto_key_id = google_kms_crypto_key.kubernetes_disk.id
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member        = "serviceAccount:service-${data.google_project.project.number}@compute-system.iam.gserviceaccount.com"
}
