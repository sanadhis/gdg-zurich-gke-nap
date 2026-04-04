module "kms" {
  source = "./kms"

  project_id     = var.project_id
  project_region = var.project_region
}

module "state_bucket" {
  source = "./bucket"
  name   = "gdg-zurich-gke-nap-demo"

  project_id     = var.project_id
  project_region = var.project_region
  kms_key        = module.kms.bucket_kms_key.id
}