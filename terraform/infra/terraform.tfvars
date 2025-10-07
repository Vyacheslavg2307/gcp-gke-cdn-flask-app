project_id             = "viacheslav-horbachov-idp"
region                 = "europe-north1"
environment            = "idp"
terraform_state_bucket = "viacheslav-horbachov-idp-tf-state"

# Network
network_name        = "viacheslav-horbachov-idp-vpc"
private_subnet_name = "viacheslav-horbachov-private-subnet"
private_subnet_cidr = "10.0.1.0/24"
gke_pods_cidr       = "10.1.0.0/16"
gke_services_cidr   = "10.2.0.0/16"
gke_master_cidr     = "172.16.0.0/28"

# GKE
gke_cluster_name   = "viacheslav-horbachov-gke"
gke_node_pool_name = "viacheslav-horbachov-pool"
gke_machine_type   = "e2-medium"
gke_min_nodes      = 1
gke_max_nodes      = 3
gke_disk_size_gb   = 20
gke_disk_type      = "pd-standard"

# Artifact Registry
artifact_registry_repo_id = "viacheslav-horbachov-flask-app"

# Storage Bucket
static_bucket_name = "viacheslav-horbachov-idp-static"
lb_name            = "viacheslav-horbachov-flask-app-lb"
