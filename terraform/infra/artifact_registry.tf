module "artifact_registry" {
  source  = "GoogleCloudPlatform/artifact-registry/google"
  version = "~> 0.7"

  project_id    = var.project_id
  location      = var.region
  format        = local.constants.artifact_registry_format
  repository_id = var.artifact_registry_repo_id
  description   = "Docker repository for Flask application"

  labels = {
    environment = var.environment
  }

  # Note: IAM permissions added separately below
  members = {}
}

resource "google_artifact_registry_repository_iam_member" "gke_reader" {
  project    = var.project_id
  location   = var.region
  repository = module.artifact_registry.artifact_name
  role       = "roles/artifactregistry.reader"
  member     = "serviceAccount:${module.gke.service_account}"
}
