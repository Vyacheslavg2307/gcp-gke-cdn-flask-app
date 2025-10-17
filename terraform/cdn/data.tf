# Data sources
data "google_storage_bucket" "static_bucket" {
  name    = var.static_bucket_name
  project = var.project_id
}

data "google_compute_network_endpoint_group" "flask_neg_a" {
  name    = "flask-app-neg"
  zone    = "${var.region}-a"
  project = var.project_id
}

data "google_compute_network_endpoint_group" "flask_neg_b" {
  name    = "flask-app-neg"
  zone    = "${var.region}-b"
  project = var.project_id
}

data "google_compute_network_endpoint_group" "flask_neg_c" {
  name    = "flask-app-neg"
  zone    = "${var.region}-c"
  project = var.project_id
}

data "google_compute_global_address" "lb_ip" {
  name    = "${var.lb_name}-ip"
  project = var.project_id
}

