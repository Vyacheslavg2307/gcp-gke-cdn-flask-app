module "static_bucket" {
  source  = "terraform-google-modules/cloud-storage/google"
  version = "~> 6.0"

  project_id = var.project_id
  location   = var.region
  names      = [var.static_bucket_name]

  bucket_policy_only = {
    "${var.static_bucket_name}" = true
  }

  labels = {
    environment = var.environment
  }

  website = {
    main_page_suffix = local.constants.bucket_website_main_page
    not_found_page   = local.constants.bucket_website_404_page
  }
}
