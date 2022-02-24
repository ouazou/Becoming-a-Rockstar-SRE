
resource "google_compute_firewall" "firewall-rule" {
  name    = "${var.fwrule.name}-firewall-rule"
  network = var.vpc_name
  direction = var.fwrule.direction
  dynamic "allow" {
    for_each = var.fwrule.allows==null?[]:var.fwrule.allows
    content {
       protocol = allow.value.protocol
       ports    = allow.value.ports
      }
    
    }
  dynamic "deny" {
    for_each = var.fwrule.denies==null?[]:var.fwrule.denies
    content {
      protocol = deny.value.protocol
      ports    = deny.value.ports
      }
   }
  source_tags             = var.fwrule.source_tags
  source_service_accounts = var.fwrule.source_service_accounts
  source_ranges           = var.fwrule.source_ranges
  target_tags             = var.fwrule.target_tags
  target_service_accounts = var.fwrule.target_service_accounts
  destination_ranges      = var.fwrule.destination_ranges
  priority                = var.fwrule.priority
}


