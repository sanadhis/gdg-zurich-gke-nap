variable "horizontal_pod_autoscaling" {
  description = "Whether to enable the horizontal pod autoscaling addon"
  type        = bool
  default     = true
}

variable "vertical_pod_autoscaling" {
  description = "Whether to enable the verticale pod autoscaling addon"
  type        = bool
  default     = false
}

variable "http_load_balancing" {
  description = "Whether to enable the http (L7) load balancing addon"
  type        = bool
  default     = true
}

variable "enable_istio" {
  description = "Enable the installation of the istio modules"
  type        = bool
  default     = false
}

variable "enable_node_local_dns_cache" {
  type        = bool
  default     = true
  description = "Whether to enable the GKE NodeLocal DNSCache as cluster addon."
}
