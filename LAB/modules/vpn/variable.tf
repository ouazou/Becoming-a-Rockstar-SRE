#############################
## Classic VPN - Variables ##
#############################

variable "network_id" {
  description = "VPN Network id"
}

variable "vpn_gateway_external_ip" {
  type        = string
  description = "Public IP of the external VPN Gateway"
}

variable "peer_vpn_gateway_external_ip" {
  type        = string
  description = "Public IP of the external VPN Gateway"
}


variable "vpn_shared_secret" {
  description = "Tunnel shared secret"
  type        = string
}

variable "vpn_destination_ip_range" {
  description = "Router Interface IP Range"
  type        = string
}

variable "tags" {
  type = list(string)
}

 