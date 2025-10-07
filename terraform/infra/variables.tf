# General
variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "terraform_state_bucket" {
  description = "GCS bucket name for Terraform state"
  type        = string
}

# Network / VPC
variable "network_name" {
  description = "VPC network name"
  type        = string
}

variable "private_subnet_name" {
  description = "Private subnet name for GKE nodes"
  type        = string
}

variable "private_subnet_cidr" {
  description = "Private subnet CIDR for GKE nodes (primary range)"
  type        = string
}

variable "gke_pods_cidr" {
  description = "Secondary IP range CIDR for Kubernetes pods"
  type        = string
}

variable "gke_services_cidr" {
  description = "Secondary IP range CIDR for Kubernetes services (ClusterIP)"
  type        = string
}

variable "gke_master_cidr" {
  description = "CIDR block for GKE master nodes (control plane)"
  type        = string
}

# GKE cluster
variable "gke_cluster_name" {
  description = "GKE cluster name"
  type        = string
}

variable "gke_node_pool_name" {
  description = "GKE node pool name"
  type        = string
}

variable "gke_machine_type" {
  description = "Machine type for GKE nodes"
  type        = string
}

variable "gke_min_nodes" {
  description = "Minimum number of nodes in the pool"
  type        = number
}

variable "gke_max_nodes" {
  description = "Maximum number of nodes in the pool"
  type        = number
}

variable "gke_disk_size_gb" {
  description = "Disk size for GKE nodes in GB"
  type        = number
}

variable "gke_disk_type" {
  description = "Disk type for GKE nodes"
  type        = string
}

# Artifact Registry (infra creates it)
variable "artifact_registry_repo_id" {
  description = "Artifact Registry repository ID"
  type        = string
}

# Storage (infra creates bucket for Terraform state)
variable "static_bucket_name" {
  description = "GCS bucket name for static files"
  type        = string
}

variable "lb_name" {
  type        = string
  description = "Name for load balancer resources"
}