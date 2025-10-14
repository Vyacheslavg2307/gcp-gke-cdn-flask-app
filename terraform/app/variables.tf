variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
}

variable "terraform_state_bucket" {
  description = "GCS bucket name for Terraform state"
  type        = string
}

variable "gke_cluster_name" {
  description = "GKE cluster name"
  type        = string
}

variable "artifact_registry_repo_id" {
  description = "Artifact Registry repository ID"
  type        = string
}

variable "app_name" {
  description = "Name of the application (used for Helm release)"
  type        = string
  default     = "flask-app"
}

variable "image_tag" {
  description = "Docker image tag for deployment"
  type        = string
  default     = "v1"
}

