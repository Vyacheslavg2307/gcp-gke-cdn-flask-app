output "vpc_name" {
  value = module.vpc.network_name
}

output "subnet_name" {
  value = module.vpc.subnets_names[0]
}

output "gke_cluster_name" {
  value = module.gke.name
}

output "gke_cluster_endpoint" {
  value     = module.gke.endpoint
  sensitive = true
}

output "gke_cluster_ca_certificate" {
  value     = module.gke.ca_certificate
  sensitive = true
}

output "gke_service_account" {
  value = module.gke.service_account
}

output "artifact_registry_repository_id" {
  value = module.artifact_registry.artifact_id
}

output "docker_registry_url" {
  value = "${var.region}-docker.pkg.dev/${var.project_id}/${var.artifact_registry_repo_id}"
}

output "gcs_bucket_name" {
  value = module.static_bucket.name
}

output "gcs_bucket_url" {
  value = module.static_bucket.url
}

output "kubectl_config_command" {
  description = "Command to configure kubectl"
  value       = "gcloud container clusters get-credentials ${module.gke.name} --region ${var.region} --project ${var.project_id}"
}

output "lb_ip" {
  description = "External IP address of the HTTP Load Balancer"
  value       = google_compute_global_address.default.address
}