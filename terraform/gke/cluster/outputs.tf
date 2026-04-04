output "name" {
  description = "The name of the cluster."
  value       = google_container_cluster.cluster.name
}

output "master_version" {
  description = "The Kubernetes control plane version."
  value       = google_container_cluster.cluster.master_version
}

output "endpoint" {
  description = "The IP address of the cluster master."
  sensitive   = true
  value       = google_container_cluster.cluster.endpoint
}

output "private_endpoint" {
  description = "The IP address of the cluster master."
  sensitive   = true
  value       = google_container_cluster.cluster.private_cluster_config[0].private_endpoint
}

output "client_certificate" {
  description = "Public certificate used by clients to authenticate to the cluster endpoint."
  value       = base64decode(google_container_cluster.cluster.master_auth[0].client_certificate)
}

output "client_key" {
  description = "Private key used by clients to authenticate to the cluster endpoint."
  value       = base64decode(google_container_cluster.cluster.master_auth[0].client_key)
}

output "cluster_ca_certificate" {
  description = "The public certificate that is the root of trust for the cluster."
  value       = base64decode(google_container_cluster.cluster.master_auth[0].cluster_ca_certificate)
}

output "kubernetes_disk_key" {
  description = "KMS key supposed to be used to encrypt K8S data (disks, etcd, etc)"
  value       = google_kms_crypto_key.kubernetes_disk.id
}

output "kubernetes_serviceaccount" {
  description = "Serviceaccount for K8S VMs"
  value       = google_service_account.kubernetes_service_account.email
}

output "network_tag" {
  description = "Network tag to be used for cluster nodes"
  value       = local.network_tag
}
