variable "service_account_id" {
  type        = string
  default     = "kubernetes-service-account"
  description = "How to name the service account to be used for nodes provisioning"
}

variable "gsuite_domain_name" {
  description = "The domain name for use with Google security groups in Kubernetes RBAC. If a value is provided, the cluster will be initialized with security group `gke-security-groups@[yourdomain.com]`."
  type        = string
  default     = null
}

variable "key_algorithm" {
  type        = string
  default     = "GOOGLE_SYMMETRIC_ENCRYPTION"
  description = "Algorithm for KMS keys"
}

variable "key_protection_level" {
  type        = string
  default     = "SOFTWARE"
  description = "Protection level for KMS keys can be SOFTWARE or HSM"
}

variable "disk_key_name" {
  type        = string
  default     = "kubernetes-data"
  description = "Name of the KMS key used for K8s disk."
}
