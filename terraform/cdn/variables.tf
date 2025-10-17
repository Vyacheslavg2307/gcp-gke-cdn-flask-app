variable "cdn_default_ttl" {
  type        = number
  default     = 3600
}

variable "cdn_max_ttl" {
  type        = number
  default     = 86400
}

variable "cdn_client_ttl" {
  type        = number
  default     = 60
}

variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
}

variable "static_bucket_name" {
  description = "Existing GCS bucket name for static files"
  type        = string
}

variable "lb_name" {
  type        = string
  description = "Name prefix for all load balancer and CDN resources"
}
