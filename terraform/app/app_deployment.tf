# Deploy Flask application via Helm
resource "null_resource" "deploy_flask_app" {
  depends_on = [
    data.google_container_cluster.gke
  ]

  triggers = {
    cluster_endpoint = data.google_container_cluster.gke.endpoint
    image_tag        = var.image_tag
    helm_chart_hash  = filemd5("${path.module}/../../helm/flask-app/values.yaml")
    app_name         = var.app_name
  }

  provisioner "local-exec" {
    command = <<-EOT
      echo "Configuring kubectl for GKE cluster..."
      gcloud container clusters get-credentials ${var.gke_cluster_name} \
        --region ${var.region} \
        --project ${var.project_id}

      echo "Building Docker image..."
      docker build -t ${var.region}-docker.pkg.dev/${var.project_id}/${var.artifact_registry_repo_id}/${var.app_name}:${var.image_tag} ../../app

      echo "Authenticating Docker with Artifact Registry..."
      gcloud auth configure-docker ${var.region}-docker.pkg.dev

      echo "Pushing Docker image..."
      docker push ${var.region}-docker.pkg.dev/${var.project_id}/${var.artifact_registry_repo_id}/${var.app_name}:${var.image_tag}

      echo "Creating namespace..."
      kubectl create namespace app --dry-run=client -o yaml | kubectl apply -f -

      echo "Deploying Flask app via Helm..."
      helm upgrade --install ${var.app_name} ../../helm/flask-app \
        --namespace app \
        --set image.tag=${var.image_tag} \
        --wait \
        --timeout 5m
    EOT
  }

  # Cleanup when destroying
  provisioner "local-exec" {
    when    = destroy
    command = "helm uninstall ${self.triggers.app_name} --namespace app 2>/dev/null || true"
    on_failure = continue
  }
}

