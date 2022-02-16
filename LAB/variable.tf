variable "var_project" {
         type = string
    }

variable "var_subnet_suffix_a" {
         type = string
    }
variable "var_subnet_suffix_b" {
         type = string
    }
variable "var_vpc_name" { 
         type = string
    }

variable "private_subnet_1" {
         type = string
    }
variable "private_subnet_2" {
         type = string
    }

variable "var_region_name" {
     type = string
}

variable "var_zone" {
   type = string
}

variable "var_vpn_gateway_external_ip" {
  type        = string
  description = "Public IP of the external VPN Gateway"
}

variable "var_peer_vpn_gateway_external_ip" {
  type        = string
  description = "Public IP of the external VPN Gateway"
}


variable "var_vpn_shared_secret" {
  description = "Tunnel shared secret"
  type        = string
}

variable "var_vpn_destination_ip_range" {
  description = "Router Interface IP Range"
  type        = string
}
