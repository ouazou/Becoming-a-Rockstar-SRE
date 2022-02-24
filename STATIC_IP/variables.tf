#############################
## Classic VPN - Variables ##
#############################

variable "project_id" {
  description = "Project id"
  type        = string
}

variable "region" {
  type        = string
  description = "GCP region"
}

variable "zone" {
  type        = string
  description = "GCP zone"
}
