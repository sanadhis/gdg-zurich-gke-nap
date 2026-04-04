variable "project_id" {
  description = "The GCP project ID to host the cluster"
  type        = string
}

variable "project_region" {
  description = "The GCP project location (region or zone) to host the cluster"
  type        = string
}

variable "cluster_name" {
  description = "The name of the GKE cluster"
  type        = string
}

variable "description" {
  description = "The description of the cluster"
  type        = string
  default     = null
}

variable "network" {
  description = "A reference (self link) to the network to host the cluster in"
  type        = string
}

variable "subnetwork" {
  description = "A reference (self link) to the subnetwork to host the cluster in"
  type        = string
}

variable "logging_service" {
  description = "The logging service that the cluster should write logs to."
  type        = string
  default     = "logging.googleapis.com/kubernetes"

  validation {
    condition     = contains(["logging.googleapis.com/kubernetes", "logging.googleapis.com", "none"], var.logging_service)
    error_message = "The logging service must be one of logging.googleapis.com/kubernetes, logging.googleapis.com or none"
  }
}

variable "monitoring_service" {
  description = "The monitoring service that the cluster should write metrics to."
  type        = string
  default     = "monitoring.googleapis.com/kubernetes"

  validation {
    condition     = contains(["monitoring.googleapis.com/kubernetes", "monitoring.googleapis.com", "none"], var.monitoring_service)
    error_message = "The monitoring service must be one of monitoring.googleapis.com/kubernetes, monitoring.googleapis.com or none"
  }
}

variable "kubernetes_version" {
  description = "The Kubernetes version of the masters. If set to 'latest' it will pull latest available version in the selected region."
  type        = string
  default     = "latest"
}

variable "release_channel" {
  description = "Which release channel should be used for this cluster"
  type        = string
  default     = "REGULAR"

  validation {
    condition     = contains(["UNSPECIFIED", "RAPID", "REGULAR", "STABLE"], var.release_channel)
    error_message = "The release channel must be one of UNSPECIFIED, RAPID, REGULAR or STABLE"
  }
}

variable "maintenance_start_time" {
  description = "Time window specified for daily maintenance operations in RFC3339 format"
  type        = string
  default     = "02:00"
}

variable "disable_minor_upgrades" {
  type        = bool
  default     = false
  description = "Flag to indicate whether we want to allow minor version upgrade during maintenance window as part of following release channel version."
}

variable "image_type" {
  description = "The image type to use for the node pool."
  type        = string
  default     = "COS_CONTAINERD"

  validation {
    condition     = contains(["COS_CONTAINERD", "UBUNTU_CONTAINERD"], var.image_type)
    error_message = "The image type must be one of COS_CONTAINERD or UBUNTU_CONTAINERD"
  }
}

variable "shielded_nodes" {
  description = "Enable the new shielded node feature on this cluster"
  type        = bool
  default     = false
}

variable "deletion_protection" {
  description = "Whether to enable deletion protection for the cluster. If true, the cluster cannot be deleted until this is set to false."
  type        = bool
  default     = true
}
