module "gke" {
  source  = "terraform-google-modules/kubernetes-engine/google//modules/private-cluster"
  version = "~> 34.0"

  project_id        = var.project_id
  name              = var.gke_cluster_name
  region            = var.region
  zones             = ["${var.region}-a", "${var.region}-b", "${var.region}-c"]
  network           = module.vpc.network_name
  subnetwork        = module.vpc.subnets_names[0]
  ip_range_pods     = "pods"
  ip_range_services = "services"

  enable_private_nodes    = true
  master_ipv4_cidr_block  = var.gke_master_cidr

  network_policy             = true

  remove_default_node_pool = true
  deletion_protection      = false
  
  # Grant service account Artifact Registry reader access
  grant_registry_access    = true

  node_pools = [
    {
      name               = var.gke_node_pool_name
      machine_type       = var.gke_machine_type
      min_count          = var.gke_min_nodes
      max_count          = var.gke_max_nodes
      local_ssd_count    = 0
      disk_size_gb       = var.gke_disk_size_gb
      disk_type          = var.gke_disk_type
      image_type         = local.constants.gke_image_type
      auto_repair        = true
      auto_upgrade       = true
      preemptible        = false
      initial_node_count = var.gke_min_nodes
    }
  ]

  node_pools_oauth_scopes = {
    all = [
      "https://www.googleapis.com/auth/cloud-platform",
    ]
  }

  node_pools_labels = {
    all = {
      environment = var.environment
    }
  }

  node_pools_tags = {
    all = [
      "gke-node",
      var.environment,
    ]
  }
}
