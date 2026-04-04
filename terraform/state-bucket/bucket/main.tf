locals {
  bucket_name = var.enable_bucket_name_random_suffix ? "${var.name}-${random_id.bucket_suffix[0].hex}" : var.name
}

resource "random_id" "bucket_suffix" {
  count       = var.enable_bucket_name_random_suffix ? 1 : 0
  byte_length = 4
}

resource "google_storage_bucket" "bucket" {
  location = var.project_region
  name     = local.bucket_name

  encryption {
    default_kms_key_name = var.kms_key
  }

  dynamic "retention_policy" {
    for_each = var.hold_objects_for != 0 ? ["1"] : []
    content {
      retention_period = var.hold_objects_for
    }
  }

  dynamic "lifecycle_rule" {
    for_each = var.lifecycle_rule
    content {
      action {
        type = lifecycle_rule.value.action.type
      }
      condition {
        age                        = lifecycle_rule.value.condition.name == "age" ? lifecycle_rule.value.condition.age : null
        days_since_noncurrent_time = lifecycle_rule.value.condition.name == "days_since_noncurrent_time" ? lifecycle_rule.value.condition.age : null
      }
    }
  }

  dynamic "versioning" {
    for_each = var.versioning ? [1] : []

    content {
      enabled = true
    }
  }

  uniform_bucket_level_access = true

  lifecycle {
    ignore_changes = [
      # Allows you to manually lock a bucket. We don't do that automatically due to the obvious problems with it.
      retention_policy[0].is_locked
    ]
  }

  public_access_prevention = var.enforce_public_access_prevention ? "enforced" : "inherited"
}

resource "google_storage_bucket_iam_policy" "bucket_access" {
  bucket      = google_storage_bucket.bucket.name
  policy_data = data.google_iam_policy.bucket_policy.policy_data
}
