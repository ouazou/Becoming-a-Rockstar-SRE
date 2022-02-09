provider "google" {
  project     = "${var.var_project}"
  region = "${var.var_region_name}"
}

module "vpc" {
  source = "./modules/network" 
  vpc_name               = "${var.var_vpc_name}"
  env                    = "${var.var_env_a}"
 # var_uc1_public_subnet = "${var.uc1_public_subnet}"
 # var_uc1_private_subnet= "${var.uc1_private_subnet}"
 # var_ue1_public_subnet = "${var.ue1_public_subnet}"
 # var_ue1_private_subnet= "${var.ue1_private_subnet}"
}
module "network_a" {
  source                = "./modules/subnet"
  vpc_network_self_link = "${module.vpc.network_self_link}"
 
  env                   = "${var.var_env_a}"
  vpc_name              = "${var.var_vpc_name}"
  private_subnet        = "${var.private_subnet_1}"
  region_name           = "${var.var_region_name}"
}
module "network_b" {
  source                = "./modules/subnet"
  vpc_network_self_link = "${module.vpc.network_self_link}"
  env                   = "${var.var_env_b}"
  vpc_name              = "${var.var_vpc_name}"
  private_subnet        = "${var.private_subnet_2}"
  region_name           = "${var.var_region_name}"
}

module "vm_a" {
  source                = "./modules/vminstance"
  env                   = "${var.var_env_a}"
  vpc_name              = "${var.var_vpc_name}"
  region_name           = "${var.var_region_name}"
  zone                  = "${var.var_zone}"
  vpc_network_self_link = "${module.vpc.network_self_link}"
  private_subnet_name   = "${module.network_a.private_subnet_name}"
  vm_tags = ["ssh","http","${var.var_vpc_name}${var.var_env_a}"]
  externalIp = false
}

module "vm_b" {
  source                = "./modules/vminstance"
  env                   = "${var.var_env_b}"
  vpc_name              = "${var.var_vpc_name}"
  region_name           = "${var.var_region_name}"
  zone                  = "${var.var_zone}"
  vpc_network_self_link = "${module.vpc.network_self_link}"
  private_subnet_name   = "${module.network_b.private_subnet_name}"
  vm_tags = ["ssh","http","${var.var_vpc_name}${var.var_env_b}"]
  externalIp = true
}

 module "vpn_classic" {
   source                        = "./modules/vpn"
   network_id                    = "${module.vpc.network_id}"
   vpn_gateway_external_ip       = "${var.var_vpn_gateway_external_ip}"
   peer_vpn_gateway_external_ip  = "${var.var_peer_vpn_gateway_external_ip}"
   vpn_shared_secret             = "${var.var_vpn_shared_secret}" 
   vpn_destination_ip_range      = "${var.var_vpn_destination_ip_range}"
 }



module "firewall" {
  source                = "./modules/firewall"
  vpc_name = "${module.vpc.name}"
  subnet_range = ["${var.private_subnet_1}","${var.private_subnet_2}"]
  
}


######################################################################
# Display Output Public Instance
######################################################################
output "private_address_nework_a" { value = "${module.network_a}"}
output "private_address_nework_b" { value = "${module.network_b}"}
output "webserver_a_external_ip" { value = "${module.vm_a.webserver_ip}"}
output "webserver_b_external_ip" { value = "${module.vm_b.webserver_ip}"}
output "vpc_self_link" { value = "${module.vpc.network_self_link}"}
