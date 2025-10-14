data "google_container_cluster" "gke" {
  name     = var.gke_cluster_name
  project  = var.project_id
  location = var.region
}

data "google_artifact_registry_repository" "artifact_registry" {
  repository_id = var.artifact_registry_repo_id
  project       = var.project_id
  location      = var.region
}