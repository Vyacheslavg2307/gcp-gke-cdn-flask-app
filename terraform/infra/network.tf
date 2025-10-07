# Firewall Rules
module "firewall_rules" {
  source  = "terraform-google-modules/network/google//modules/firewall-rules"
  version = "~> 9.0"

  project_id   = var.project_id
  network_name = module.vpc.network_name

  rules = [
    {
      name        = "allow-health-checks"
      description = "Allow Google Cloud Load Balancer health checks. These IP ranges are managed by Google and documented at: https://cloud.google.com/load-balancing/docs/health-checks#fw-rule"
      direction   = local.constants.firewall_direction
      priority    = local.constants.firewall_priority
      ranges      = local.google_health_check_ranges
      target_tags = [local.constants.gke_node_tag]

      allow = [{
        protocol = "tcp"
        ports    = local.firewall_health_check_ports
      }]

      deny = []
      log_config = {
        metadata = local.constants.firewall_log_metadata
      }
    },
    {
      name        = "allow-internal-vpc"
      description = "Allow all internal communication between GKE nodes, pods, and services within the VPC"
      direction   = local.constants.firewall_direction
      priority    = local.constants.firewall_priority
      ranges      = local.internal_ranges
      target_tags = null

      allow = [
        {
          protocol = "tcp"
          ports    = ["0-65535"]
        },
        {
          protocol = "udp"
          ports    = ["0-65535"]
        },
        {
          protocol = "icmp"
          ports    = []
        }
      ]

      deny = []
      log_config = {
        metadata = local.constants.firewall_log_metadata
      }
    },
    {
      name        = "allow-iap-ssh"
      description = "Allow SSH access via Identity-Aware Proxy (IAP) for secure remote access without bastion hosts. IP range documented at: https://cloud.google.com/iap/docs/using-tcp-forwarding#create-firewall-rule"
      direction   = local.constants.firewall_direction
      priority    = local.constants.firewall_priority
      ranges      = local.google_iap_ranges
      target_tags = [local.constants.gke_node_tag]

      allow = [{
        protocol = "tcp"
        ports    = local.firewall_ssh_port
      }]

      deny = []
      log_config = {
        metadata = local.constants.firewall_log_metadata
      }
    }
  ]
}

module "vpc" {
  source  = "terraform-google-modules/network/google"
  version = "~> 9.0"

  project_id   = var.project_id
  network_name = var.network_name
  routing_mode = local.constants.vpc_routing_mode

  subnets = [
    {
      subnet_name           = var.private_subnet_name
      subnet_ip             = var.private_subnet_cidr
      subnet_region         = var.region
      subnet_private_access = true
    }
  ]

  secondary_ranges = {
    "${var.private_subnet_name}" = [
      {
        range_name    = "pods"
        ip_cidr_range = var.gke_pods_cidr
      },
      {
        range_name    = "services"
        ip_cidr_range = var.gke_services_cidr
      }
    ]
  }
}

module "cloud_router" {
  source  = "terraform-google-modules/cloud-router/google"
  version = "~> 6.0"

  project = var.project_id
  name    = "${var.network_name}-router"
  network = module.vpc.network_name
  region  = var.region

  nats = [{
    name                               = "${var.network_name}-nat"
    source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"
    log_config = {
      enable = true
      filter = "ERRORS_ONLY"
    }
  }]
}

resource "google_compute_global_address" "default" {
  name    = "${var.lb_name}-ip"
  project = var.project_id
}