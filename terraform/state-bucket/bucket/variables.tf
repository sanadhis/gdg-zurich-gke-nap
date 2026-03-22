variable "name" {
  description = "The name of the the bucket (required)"
  type        = string
}

variable "enable_bucket_name_random_suffix" {
  default     = false
  description = "Whether to append a random suffix to the bucket name"
  type        = bool
}

variable "project_id" {
  description = "ID of the current project (required)"
  type        = string
}

variable "project_region" {
  description = "Region of the current project (required)"
  type        = string
}

variable "kms_key" {
  description = "KMS key to use (required)"
  type        = string
}

variable "extra_bucket_admins" {
  description = "Extra identities to grant bucket admin permission to"
  default     = []
  type        = list(string)
}

variable "extra_bucket_viewers" {
  description = "Extra identities to grant bucket view permission to"
  default     = []
  type        = list(string)
}

variable "hold_objects_for" {
  description = "Duration to store objects for (sets up an retention policy)"
  type        = number
  default     = 0
}

variable "lifecycle_rule" {
  description = "Duration to store objects for (sets up an retention policy)"
  type = list(object({
    action = object({
      type = string
    }),
    condition = object({
      name = optional(string, "age")
      age  = number
    })
  }))
  default = []
}

variable "versioning" {
  type        = bool
  default     = true
  description = "Enables versioning in the bucket"
}

variable "enforce_public_access_prevention" {
  type        = bool
  default     = true
  description = "If enable, force public access prevention to the bucket"
}
