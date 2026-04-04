variable "enable_intranode_visibility" {
  description = "This makes same node pod to pod traffic visible to VPC network"
  type        = bool
  default     = false
}

variable "cluster_pods_secondary_range_name" {
  description = "The name of the secondary range within the subnetwork for the cluster to use for pods. Can be duplicated by other clusters"
  type        = string
}

variable "cluster_services_secondary_range_name" {
  description = "The name of the secondary range within the subnetwork for the cluster to use for services. Cannot be duplicated by other clusters"
  type        = string
}

variable "disable_public_endpoint" {
  description = "Control whether the master's internal IP address is used as the cluster endpoint. If set to 'true', the master can only be accessed from internal IP addresses."
  type        = bool
  default     = false
}

variable "enable_private_nodes" {
  description = "Control whether nodes have internal IP addresses only. If enabled, all nodes are given only RFC 1918 private addresses and communicate with the master via private networking."
  type        = bool
  default     = true
}

variable "master_ipv4_cidr_block" {
  description = "The IP range in CIDR notation to use for the hosted master network. This range will be used for assigning internal IP addresses to the master or set of masters, as well as the ILB VIP. This range must not overlap with any other ranges in use within the cluster's network."
  type        = string
  default     = ""
}

variable "enable_network_policy" {
  description = "Whether to enable Kubernetes NetworkPolicy on the master, which is required to be enabled to be used on Nodes."
  type        = bool
  default     = true
}

variable "network_policy_provider" {
  description = "Provider for Kubernetes NetworkPolicy. If enable_network_policy is true, this must be set."
  type        = string
  default     = "CALICO"
}

variable "master_authorized_networks_config" {
  description = "The desired configuration options for master authorized networks."
  type = list(object({
    cidr_blocks = list(object({
      cidr_block   = string
      display_name = optional(string)
    }))
  }))
  default = []
}

variable "master_allowed_ports_on_cluster" {
  description = "Which additional ports to make accessible inside the cluster for access by the master nodes (needed for admission webhooks!)"
  type        = list(number)
  default     = []
}
