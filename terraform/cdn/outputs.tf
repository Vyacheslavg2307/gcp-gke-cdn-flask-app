output "lb_ip" {
  value       = data.google_compute_global_address.lb_ip.address
  description = "Public IP of the load balancer"
}

output "lb_url" {
  value       = "http://${data.google_compute_global_address.lb_ip.address}"
  description = "HTTP URL for the load balancer"
}


output "gke_backend_service" {
  description = "Name of the backend service pointing to GKE"
  value       = google_compute_backend_service.gke_backend.name
}

output "static_backend_bucket" {
  description = "Name of the backend bucket for static content"
  value       = google_compute_backend_bucket.static_backend.name
}
