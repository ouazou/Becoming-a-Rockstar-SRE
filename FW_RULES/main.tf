#####################
## Provider - Main ##
#####################

terraform {
  experiments = [module_variable_optional_attrs]
  required_version = ">= 0.13"
}

locals {
 
 terraform_service_account = "terraform-sa@org-admin-342023.iam.gserviceaccount.com"
 
}

provider "google" {
 alias = "impersonation"
 scopes = [
   "https://www.googleapis.com/auth/cloud-platform",
   "https://www.googleapis.com/auth/userinfo.email",
 ]
}

data "google_service_account_access_token" "default" {
 provider                   = google.impersonation
 target_service_account  = local.terraform_service_account
 scopes                   = ["userinfo-email", "cloud-platform"]
 lifetime                = "1200s"
}


provider "google" {
 project         = var.var_project_id
 access_token = data.google_service_account_access_token.default.access_token
 request_timeout    = "60s"
 region      = var.var_region
 zone        = var.var_zone
}

module "firewall" {
  for_each = fileset("${path.module}/firewall-rules", "rules_${var.var_vpc_name}/**")
  source       = "./modules/firewall"
  vpc_name     = "${var.var_vpc_name}-vpc"
  fwrule       = jsondecode(file("${path.module}/firewall-rules/${each.value}"))
}