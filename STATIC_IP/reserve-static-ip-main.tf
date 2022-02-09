

#####################
## Provider - Main ##
#####################

terraform {
  required_version = ">= 0.13"
  # backend "gcs" {
  #   credentials = "account.json"
  #   bucket  = "ycit018-cloud-gcp-tfstate"
  #   prefix  = "core/core-state"
  # }
}

provider "google" {
  project     = "${var.project_id}"
  #credentials = file(var.gcp_auth_file)
  region      = var.region
}

############################
## Classic VPN STATIC IP GCP - RESERVATION ##
############################

# Create a Static IP for Classic VPN
resource "google_compute_address" "vpn-static-ip" {
  name    = "vpn-gateway-classic-ip"
  project = "${var.project_id}"
}


output "vpn-static-external-ip" {
  value= google_compute_address.vpn-static-ip.address
}