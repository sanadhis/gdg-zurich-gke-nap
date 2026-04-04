variable "nap_max_nodes_per_zone" {
  type        = number
  default     = 3
  description = "Approximate max total nodes per zone."
}

variable "nap_max_cpu_per_node" {
  type        = number
  default     = 4
  description = "Max CPU per node that can be provisioned by NAP. Remember to check project-level Quotas"
}

variable "nap_max_memory_per_node" {
  type        = number
  default     = 16
  description = "Max memory per node that can be provisioned by NAP. Remember to check project-level Quotas"
}

variable "nap_autoscaling_profile" {
  type        = string
  default     = "BALANCED"
  description = "NAP node placement strategy. Either BALANCED or OPTIMIZE_UTILIZATION"

  validation {
    condition     = contains(["BALANCED", "OPTIMIZE_UTILIZATION"], var.nap_autoscaling_profile)
    error_message = "nap_autoscaling_profile must be one of 'BALANCED' or 'OPTIMIZE_UTILIZATION'."
  }
}

variable "nap_enable_default_compute_class" {
  type        = bool
  default     = true
  description = "Enable the default compute class for this cluster"
}

variable "nap_disk_type" {
  description = "Default to using SSDs for imaging fetching performance."
  type        = string
  default     = "pd-ssd"
}

variable "nap_disk_size" {
  description = "Per node boot disk size"
  type        = number
  default     = 50
}
