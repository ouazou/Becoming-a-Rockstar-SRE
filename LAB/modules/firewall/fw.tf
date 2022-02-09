resource "google_compute_firewall" "allow-internal" {
  name    = "${var.vpc_name}-vpc-fw-allow-internal"
  network = "${var.vpc_name}"
  allow {
    protocol = "icmp"
  }
  allow {
    protocol = "tcp"
    ports    = ["0-65535"]
  }
  allow {
    protocol = "udp"
    ports    = ["0-65535"]
  }
  source_ranges = "${var.subnet_range}"
  
}
resource "google_compute_firewall" "allow-http" {
  name    = "${var.vpc_name}-vpc-fw-allow-http"
  network = "${var.vpc_name}"
allow {
    protocol = "tcp"
    ports    = ["80"]
  }
  source_ranges = ["0.0.0.0/0"]
  target_tags = ["http"] 
}
resource "google_compute_firewall" "allow-ssh" {
  name    = "${var.vpc_name}-vpc-fw-allow-ssh"
  network = "${var.vpc_name}"
  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
  source_ranges = ["0.0.0.0/0"]
  target_tags = ["ssh"]
  }