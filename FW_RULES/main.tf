terraform {
  experiments = [module_variable_optional_attrs]
 
}
provider "google" {
  project = "${var.var_project}"
  region  = "${var.var_region_name}"
}

module "firewall" {
  for_each = fileset("${path.module}/firewall-rules", "rules_${var.var_vpc_name}/**")
  source       = "./modules/firewall"
  vpc_name     = "${var.var_vpc_name}-vpc"
  fwrule       = jsondecode(file("${path.module}/firewall-rules/${each.value}"))
}