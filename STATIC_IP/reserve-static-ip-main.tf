#####################
## Provider - Main ##
#####################

terraform {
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
 project         = var.project_id
 access_token = data.google_service_account_access_token.default.access_token
 request_timeout    = "60s"
 region      = var.region
 zone        = var.zone
}






############################
## Classic VPN STATIC IP GCP - RESERVATION ##
############################

# Create a Static IP for Classic VPN
resource "google_compute_address" "vpn-static-ip" {
  name    = "vpn-gateway-classic-ip"
  project = var.project_id
}


output "vpn-static-external-ip" {
  value= google_compute_address.vpn-static-ip.address
}