
resource "google_compute_subnetwork" "private_subnet" {
  name          =  "${format("%s","${var.vpc_name}${var.env}-pri-net")}"
  ip_cidr_range = "${var.private_subnet}"
  network      =  "${var.vpc_network_self_link}"
  region        = "${var.region_name}"
}