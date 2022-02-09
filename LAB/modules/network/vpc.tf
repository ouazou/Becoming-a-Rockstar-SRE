resource "google_compute_network" "vpc" {
  name          =  "${format("%s","${var.vpc_name}-vpc")}"
  auto_create_subnetworks = "false"
  routing_mode            = "GLOBAL"
}
