locals {
  vpc_name         = "gdg-zurich"
  gke_cluster_name = "nap-demo"
}

module "vpc" {
  source = "./vpc"

  vpc_name       = local.vpc_name
  project_id     = var.project_id
  project_region = var.project_region

  vpc_cidr = "10.28.0.0/16"
  k8s_cidr = "10.29.0.0/16"
}
