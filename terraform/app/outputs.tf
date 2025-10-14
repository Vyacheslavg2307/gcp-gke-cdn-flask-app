output "flask_app_status" {
  description = "Confirms Flask app has been deployed via Helm"
  value       = null_resource.deploy_flask_app.id != "" ? "Flask app deployed successfully" : "Deployment pending"
  depends_on  = [null_resource.deploy_flask_app]
}

output "kubectl_config_command" {
  description = "Command to configure kubectl for this cluster"
  value       = "gcloud container clusters get-credentials ${var.gke_cluster_name} --region ${var.region} --project ${var.project_id}"
}

output "artifact_registry_image_url" {
  description = "Docker image URL to push Flask app"
  value       = "${var.region}-docker.pkg.dev/${var.project_id}/${var.artifact_registry_repo_id}/${var.app_name}:${var.image_tag}"
}

output "docker_push_instructions" {
  description = "Instructions for pushing Docker images"
  value       = <<-EOT
    # Configure Docker for Artifact Registry:
    gcloud auth configure-docker ${var.region}-docker.pkg.dev
    
    # Build and tag your image:
    docker build --platform=linux/amd64 -t ${var.region}-docker.pkg.dev/${var.project_id}/${var.artifact_registry_repo_id}/${var.app_name}:${var.image_tag} ../
    
    # Push the image:
    docker push ${var.region}-docker.pkg.dev/${var.project_id}/${var.artifact_registry_repo_id}/${var.app_name}:${var.image_tag}
  EOT
}
