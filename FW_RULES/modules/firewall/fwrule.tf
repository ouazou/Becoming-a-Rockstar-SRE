
resource "google_compute_firewall" "firewall-rule" {
  for_each = each.values==null?[]:each.values
  name    = "${each.value.name}-firewall-rule"
  network = "${var.vpc_name}"
  direction = each.value.direction
  dynamic "allow" {
    for_each = each.value.allows==null?[]:each.value.allows
    content {
       protocol = allow.value.protocol
       ports    = allow.value.ports
      }
    
    }
  dynamic "deny" {
    for_each = each.value.denies==null?[]:each.value.denies
    content {
      protocol = deny.value.protocol
      ports    = deny.value.ports
      }
   }
  source_tags             = each.value.source_tags
  source_service_accounts = each.value.source_service_accounts
  source_ranges           = each.value.source_ranges
  target_tags             = each.value.target_tags
  target_service_accounts = each.value.target_service_accounts
  destination_ranges      = each.value.destination_ranges
  priority                = each.value.priority
}


