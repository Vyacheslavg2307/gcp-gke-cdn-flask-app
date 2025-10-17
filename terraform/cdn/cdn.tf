# CDN & HTTP Load Balancer for Flask App
resource "google_compute_backend_bucket" "static_backend" {
  name        = "${var.lb_name}-static-backend"
  project     = var.project_id
  bucket_name = data.google_storage_bucket.static_bucket.name
  enable_cdn  = true

  cdn_policy {
    cache_mode  = "CACHE_ALL_STATIC"
    default_ttl = var.cdn_default_ttl
    max_ttl     = var.cdn_max_ttl
    client_ttl  = var.cdn_client_ttl
  }
}

resource "google_storage_bucket_iam_member" "public_read" {
  bucket = data.google_storage_bucket.static_bucket.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}

# Health Check for GKE backend
resource "google_compute_health_check" "gke_health_check" {
  name    = "${var.lb_name}-gke-health-check"
  project = var.project_id

  http_health_check {
    port         = 8080
    request_path = "/health"
  }

  check_interval_sec  = 10
  timeout_sec         = 5
  healthy_threshold   = 2
  unhealthy_threshold = 3
}

# Backend Service for GKE
resource "google_compute_backend_service" "gke_backend" {
  name        = "${var.lb_name}-gke-backend"
  project     = var.project_id
  protocol    = "HTTP"
  port_name   = "http"
  timeout_sec = 30
  enable_cdn  = true

  health_checks = [google_compute_health_check.gke_health_check.id]

  cdn_policy {
    cache_mode  = "CACHE_ALL_STATIC"
    default_ttl = var.cdn_default_ttl
    max_ttl     = var.cdn_max_ttl
    client_ttl  = var.cdn_client_ttl
    
    cache_key_policy {
      include_host         = true
      include_protocol     = true
      include_query_string = true
    }
  }

  log_config {
    enable      = true
    sample_rate = 1.0
  }

  # NEG backends (dynamically referenced from Kubernetes service)
  backend {
    group                  = data.google_compute_network_endpoint_group.flask_neg_a.id
    balancing_mode         = "RATE"
    max_rate_per_endpoint  = 100
  }
  backend {
    group                  = data.google_compute_network_endpoint_group.flask_neg_b.id
    balancing_mode         = "RATE"
    max_rate_per_endpoint  = 100
  }
  backend {
    group                  = data.google_compute_network_endpoint_group.flask_neg_c.id
    balancing_mode         = "RATE"
    max_rate_per_endpoint  = 100
  }
}

# URL Map with Path-based Routing
resource "google_compute_url_map" "default" {
  name            = var.lb_name
  project         = var.project_id
  default_service = google_compute_backend_service.gke_backend.id

  host_rule {
    hosts        = ["*"]
    path_matcher = "allpaths"
  }

  path_matcher {
    name            = "allpaths"
    default_service = google_compute_backend_service.gke_backend.id

    # Route /static/* to GCS bucket
    path_rule {
      paths   = ["/static/*"]
      service = google_compute_backend_bucket.static_backend.id
    }
  }
}

# Target HTTP Proxy
resource "google_compute_target_http_proxy" "default" {
  name    = "${var.lb_name}-http-proxy"
  project = var.project_id
  url_map = google_compute_url_map.default.id
}

# Forwarding Rule (uses reserved static IP)
resource "google_compute_global_forwarding_rule" "default" {
  name       = "${var.lb_name}-http-forwarding-rule"
  project    = var.project_id
  target     = google_compute_target_http_proxy.default.id
  port_range = "80"
  ip_address = data.google_compute_global_address.lb_ip.address
}
