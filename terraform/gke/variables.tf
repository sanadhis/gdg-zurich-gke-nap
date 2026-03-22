variable "project_id" {
  description = "ID of the current project (required)"
  type        = string
}

variable "project_region" {
  description = "Region of the current project (required)"
  type        = string
}

variable "local_public_ipv4_ip" {
  description = "Public IPv4 address of the current workstation"
  type        = string
}
