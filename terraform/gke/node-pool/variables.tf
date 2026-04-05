variable "project_id" {
  description = "The GCP project ID to host the node pool"
  type        = string
}

variable "project_region" {
  description = "The GCP project location (region or zone) to host the node pool"
  type        = string
}

variable "cluster_name" {
  description = "Cluster that node pool belongs to"
  type        = string
}

variable "pool_name" {
  description = "Name for the node pool"
  type        = string
}

variable "initial_node_count" {
  description = "Initial number of nodes per availability zone. This is 1 per az => 3 Nodes total"
  type        = number
  default     = 1
}

variable "node_locations" {
  description = "List of AZs for nodes. Can be used to force fewer nodes in a pool. By default one node group is created per AZ in region"
  type        = list(string)
  default     = null
}

variable "pool_min_nodes" {
  description = "Minimum number of nodoes in autoscaling grooup. Set to initial_node_count for self healing."
  type        = number
}

variable "pool_max_nodes" {
  description = "Maximum number of nodes in autoscaling group. Set to inital_node_count for self-healing."
  type        = number
}

variable "location_policy" {
  description = "Location policy for autoscaling. This controls how nodes are added across zones. BALANCED is recommended for high availability, ANY is recommended for cost savings."
  type        = string
  default     = "BALANCED"

  validation {
    condition     = contains(["BALANCED", "ANY"], var.location_policy)
    error_message = "Location policy must be either BALANCED or ANY"
  }
}

variable "enable_auto_repair" {
  description = "Whether to enable auto repair for nodes in this pool. This should be true for all node pools, but can be disabled for stateful nodes if necessary."
  type        = bool
  default     = true
}

variable "enable_auto_upgrade" {
  description = "Whether to enable auto upgrade for nodes in this pool. This should be true for all node pools, but can be disabled for stateful nodes if necessary."
  type        = bool
  default     = true
}

variable "upgrade_max_surge" {
  description = "The maximum amount of additional nodes that can be added to cluster during upgrade. This should be 0 for stateful nodes"
  type        = number
  default     = 1
}

variable "upgrade_max_unavailable" {
  description = "The maximum nodes that can be unavailable during an upgrade. This should be 1 for stateful nodes."
  type        = number
  default     = 0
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

variable "machine_type" {
  description = "Size of machine, change as needed."
  type        = string
  default     = "n2-standard-4"
}

variable "node_type" {
  description = "This is node type, used to select which nodes to run things on. Examples: cpu-heavy, memory-heavy, GPU-enabled"
  type        = string
  default     = null
}

variable "extra_node_labels_map" {
  description = "You can add any additional node labels by providing a map that gets merged with defaults"
  type        = map(string)
  default     = {}
}

variable "network_tag" {
  description = "Network that all the things are in"
  type        = string
}

variable "disk_size_gb" {
  description = "Size of root disk."
  type        = number
  default     = 25
}

variable "disk_type" {
  description = "Default to using SSDs for imaging fetching performance."
  type        = string
  default     = "pd-ssd"
}

variable "disk_key" {
  description = "KMS key used to encrypt root disk. This should be set to the same key as the one used for the cluster to avoid issues with node auto repair and auto upgrade."
  type        = string
}

variable "preemptible" {
  description = "Whether nodes can be preempted for lower cost."
  type        = bool
  default     = true
}

variable "service_account_email" {
  description = "Service account used by nodes in node pool to communicate with Google APIs"
  type        = string
}

variable "taints" {
  description = "A list of taints to apply to the node"
  default     = []
  type        = list(object({ effect = string, key = string, value = string }))
}

variable "linux_node_config" {
  description = "Should the node group switch to cgroup v2 (only viable for linux nodes)"
  type = object({
    cgroup_mode = string
    sysctls     = map(string)
  })
  default = {
    cgroup_mode = "CGROUP_MODE_V2",
    sysctls     = null
  }

  validation {
    condition     = var.linux_node_config == null ? true : contains(["CGROUP_MODE_UNSPECIFIED", "CGROUP_MODE_V1", "CGROUP_MODE_V2"], var.linux_node_config.cgroup_mode)
    error_message = "Invalid cgroup param name."
  }
}

variable "network" {
  description = "Network that all the things are in"
  type        = string
}
