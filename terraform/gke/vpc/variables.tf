variable "project_id" {
  type        = string
  description = "Google project where KMS key rings will be created"
}

variable "project_region" {
  type        = string
  description = "Google location where KMS keys should be available"
}

variable "vpc_name" {
  type        = string
  description = "Name of the VPC to create"
}

variable "vpc_cidr" {
  type        = string
  default     = null
  description = "IP CIDR range for the VPC"
}

variable "k8s_cidr" {
  type        = string
  default     = null
  description = "IP CIDR range for the K8s pods and services"
}

variable "subnetwork_private_name" {
  type        = string
  description = "Private subnetwork name"
  default     = "private"
}

variable "subnetwork_public_name" {
  type        = string
  description = "Public subnetwork name"
  default     = "public"
}

variable "subnetwork_proxy_name" {
  type        = string
  description = "Proxy subnetwork name"
  default     = "proxy"
}

variable "compute_global_address_name" {
  type        = string
  description = "Compute global address name"
  default     = "google-services"
}

variable "peering_google_services_ip_cidr_range" {
  type        = string
  description = "starting address for the ip range to peer with Google Networking Services VPC"
  default     = null
}

variable "nat_ip_count" {
  type        = number
  default     = 1
  description = "Number of external IP addresses to assign to the NAT routes"
}

variable "nat_min_ports_per_vm" {
  type        = number
  default     = 1024
  description = "Number of connection a single VM can make to an external host:port combination per protocol"
}

variable "nat_name_prefix" {
  type        = string
  description = "Prefix for NAT name"
  default     = ""
}

variable "services_cidr_range" {
  type        = string
  default     = null
  description = "The IP address range of the Kubernetes services in this cluster in CIDR notation"
}

variable "pods_cidr_range" {
  type        = string
  default     = "10.128.0.0/15"
  description = "The IP address range of the Kubernetes pods in this cluster in CIDR notation"
}

variable "pods_cidr_range_name" {
  type        = string
  default     = "pods-cidr"
  description = "Name of the pods CIDR range"
}

variable "services_cidr_range_name" {
  type        = string
  default     = "services-cidr"
  description = "Name of the services CIDR range"
}

variable "private_ip_cidr_range" {
  type        = string
  description = "The CIDR range of the private subnetwork"
  default     = null
}

variable "public_ip_cidr_range" {
  type        = string
  description = "The CIDR range of the public subnetwork"
  default     = null
}

variable "proxy_ip_cidr_range" {
  type        = string
  description = "The CIDR range of the lb proxy subnetwork"
  default     = null
}

variable "create_secondary_ip_ranges" {
  type        = bool
  description = "When disabled we won't create the secondary IP ranges for the pods and services"
  default     = true
}

variable "create_proxy_subnet" {
  default     = true
  description = "Create a subnet for the internal load balancer proxies"
  type        = bool
}

variable "compute_firewall_name" {
  type        = string
  description = "The name for the compute firewall"
  default     = "allow-proxy-connection"
}

variable "extra_ip_ranges" {
  description = "Map of object containing name and range of extra ip cidr"
  default     = {}
  type = map(object({
    name  = string
    range = string
  }))
}
