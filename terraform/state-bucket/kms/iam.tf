/* Make sure Google Storage service can use the bucket key*/
resource "google_kms_crypto_key_iam_binding" "gcs" {
  crypto_key_id = google_kms_crypto_key.bucket.id
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  members = [
    "serviceAccount:${data.google_storage_project_service_account.gcs_account.email_address}"
  ]
}