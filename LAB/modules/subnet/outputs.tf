output "private_subnet_name" {
  value       = google_compute_subnetwork.private_subnet.name
  description = "The URI of the VPC being created"
}

