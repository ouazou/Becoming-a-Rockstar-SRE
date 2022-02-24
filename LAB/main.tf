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
 project     = var.var_project_id
 region      = var.var_region
 zone        = var.var_zone
 access_token = data.google_service_account_access_token.default.access_token
 request_timeout    = "60s"
 
}


module "iam_role-assign" {
  for_each = {for binding in var.var_list_iam_binding:  binding.role => binding}
  source             = "./modules/iam"
  project_id         = var.var_project_id
  iam_binding        = each.value

}

module "vpc" {
  source = "./modules/network" 
  vpc_name                = var.var_vpc_name
}
module "network_a" {
  source                  = "./modules/subnet"
  vpc_network_self_link   = module.vpc.network_self_link
  subnet_suffix           = var.var_subnet_suffix_a
  vpc_name                = var.var_vpc_name
  private_subnet_ip_range = var.private_subnet_1
  region_name             = var.var_region
}
module "network_b" {
  source                  = "./modules/subnet"
  vpc_network_self_link   =  module.vpc.network_self_link
  subnet_suffix           = var.var_subnet_suffix_b
  vpc_name                = var.var_vpc_name
  private_subnet_ip_range = var.private_subnet_2
  region_name             = var.var_region
}

module "vm_a" {
  source                = "./modules/vminstance"
  subnet_suffix         = var.var_subnet_suffix_a
  vpc_name              = var.var_vpc_name
  region_name           = var.var_region
  zone                  = var.var_zone
  vpc_network_self_link = module.vpc.network_self_link
  private_subnet_name   = module.network_a.private_subnet_name
  vm_tags               = ["ssh","http","${var.var_vpc_name}${var.var_subnet_suffix_a}"]
  externalIp            = false
  osLoginMembers        = []
  enable-ssh-2fa        = false
  ssh_keys              = join("\n", [for key in var.var_ssh_keys : format("%s:%s",key.user,file("${path.module}/sshkeys/${key.publickey}"))])
}

module "vm_b" {
  source                = "./modules/vminstance"
  subnet_suffix         = var.var_subnet_suffix_b
  vpc_name              = var.var_vpc_name
  region_name           = var.var_region
  zone                  = var.var_zone
  vpc_network_self_link = module.vpc.network_self_link
  private_subnet_name   = module.network_b.private_subnet_name
  vm_tags               = ["ssh","http","${var.var_vpc_name}${var.var_subnet_suffix_b}"]
  externalIp            = true
  osLoginMembers        = var.var_osLoginMembers
  enable-ssh-2fa        = length(var.var_osLoginMembers)>0  
  ssh_keys              = length(var.var_osLoginMembers)>0?"":join("\n", [for key in var.var_ssh_keys : format("%s:%s",key.user,file("${path.module}/sshkeys/${key.publickey}"))])
}

module "vpn_classic" {
   source                        = "./modules/vpn"
   network_id                    = module.vpc.network_id
   vpn_gateway_external_ip       = var.var_vpn_gateway_external_ip
   peer_vpn_gateway_external_ip  = var.var_peer_vpn_gateway_external_ip
   vpn_shared_secret             = var.var_vpn_shared_secret
   vpn_destination_ip_range      = var.var_vpn_destination_ip_range
   tags                          = var.var_vpn_target_tags
 }
######################################################################
# Display Output Public Instance
######################################################################
output "vpc_self_link" { value  = module.vpc.network_self_link}
output "private_address_subnet_a" { value  = module.network_a}
output "private_address_subnet_b" { value  = module.network_b}
output "webserver_external_ip" { value  = "${var.var_vpc_name}b1 :${module.vm_b.webserver_ip}"}

