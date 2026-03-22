data "google_iam_policy" "bucket_policy" {
  binding {
    role = "roles/storage.admin"
    members = concat([
      "projectEditor:${var.project_id}",
      "projectOwner:${var.project_id}",
    ], var.extra_bucket_admins)
  }
  binding {
    role = "roles/storage.objectViewer"
    members = concat([
      "projectViewer:${var.project_id}",
    ], var.extra_bucket_viewers)
  }
}
