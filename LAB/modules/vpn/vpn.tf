############################
## Classic VPN GCP - Main ##
############################


# Create a Classic VPN
resource "google_compute_vpn_gateway" "vpn-gateway-classic" {
  name    = "vpn-gateway-classic"
  network = var.network_id
}

# VPN Forwarding Rule ESP
resource "google_compute_forwarding_rule" "vpn-fr-esp-classic" {
  name        = "vpn-gateway-fr-esp"
  ip_protocol = "ESP"
  ip_address  = var.vpn_gateway_external_ip
  target      = google_compute_vpn_gateway.vpn-gateway-classic.id
}

# VPN Forwarding Rule UDP 500
resource "google_compute_forwarding_rule" "vpn-fr-udp500-classic" {
  name        = "vpn-gateway-fr-udp500"
  ip_protocol = "UDP"
  port_range  = "500"
  ip_address  = var.vpn_gateway_external_ip
  target      = google_compute_vpn_gateway.vpn-gateway-classic.id
}

# VPN Forwarding Rule UDP 4500
resource "google_compute_forwarding_rule" "vpn-fr-udp4500-classic" {
  name        = "vpn-gateway-fr-udp4500"
  ip_protocol = "UDP"
  port_range  = "4500"
  ip_address  = var.vpn_gateway_external_ip
  target      = google_compute_vpn_gateway.vpn-gateway-classic.id
}



# VPN Tunnel
resource "google_compute_vpn_tunnel" "vpn-tunnel-classic" {
  depends_on = [
    google_compute_forwarding_rule.vpn-fr-esp-classic,
    google_compute_forwarding_rule.vpn-fr-udp500-classic,
    google_compute_forwarding_rule.vpn-fr-udp4500-classic,
  ]

  name               = "vpn-tunnel-classic"
  peer_ip            = var.peer_vpn_gateway_external_ip
  shared_secret      = var.vpn_shared_secret
  target_vpn_gateway = google_compute_vpn_gateway.vpn-gateway-classic.id
  local_traffic_selector= ["0.0.0.0/0"]
  remote_traffic_selector= ["0.0.0.0/0"]

 }

resource "google_compute_route" "vpn-route" {
  name       = "vpn-route1"
  network    = var.network_id
  dest_range = var.vpn_destination_ip_range
  priority   = 1000
  next_hop_vpn_tunnel =  google_compute_vpn_tunnel.vpn-tunnel-classic.name
  tags         = var.tags
}



