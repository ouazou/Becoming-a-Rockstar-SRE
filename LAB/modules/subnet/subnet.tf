
resource "google_compute_subnetwork" "private_subnet" {
  name          =  "${format("%s","${var.vpc_name}${var.subnet_suffix}-pri-net")}"
  ip_cidr_range = "${var.private_subnet_ip_range}"
  network      =  "${var.vpc_network_self_link}"
  region        = "${var.region_name}"
}