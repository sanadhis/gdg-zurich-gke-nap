variable "project_id" {
  type        = string
  description = "Google project where KMS key rings will be created"
}

variable "project_region" {
  type        = string
  description = "Google location where KMS keys should be available"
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
