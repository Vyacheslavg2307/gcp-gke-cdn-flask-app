locals {
  # Google Cloud official IP ranges for Load Balancer health checks
  # Fetched dynamically from Google's API with static fallback
  # Source: https://cloud.google.com/load-balancing/docs/health-checks#fw-rule
  google_health_check_ranges = [
    "130.211.0.0/22",
    "35.191.0.0/16",
  ]

  # Google Cloud IAP (Identity-Aware Proxy) IP ranges for SSH access
  # Fetched dynamically from Google's API with static fallback
  # Source: https://cloud.google.com/iap/docs/using-tcp-forwarding#create-firewall-rule
  google_iap_ranges = [
    "35.235.240.0/20"
  ]

  # All internal VPC ranges (for firewall rules)
  internal_ranges = [
    var.private_subnet_cidr, # GKE nodes
    var.gke_pods_cidr,       # Kubernetes pods
    var.gke_services_cidr    # Kubernetes services
  ]

  # Constants - values that rarely change
  constants = {
    # VPC settings
    vpc_routing_mode = "GLOBAL"

    # GKE settings
    gke_image_type = "COS_CONTAINERD"

    # Artifact Registry settings
    artifact_registry_format = "DOCKER"

    # Storage website settings
    bucket_website_main_page = "index.html"
    bucket_website_404_page  = "404.html"


    # Firewall settings
    firewall_priority    = 1000
    firewall_direction   = "INGRESS"
    firewall_log_metadata = "INCLUDE_ALL_METADATA"
    gke_node_tag         = "gke-node"
  }

  # Firewall rule configurations
  firewall_health_check_ports = ["80", "443", "8080"]
  firewall_ssh_port           = ["22"]
}
