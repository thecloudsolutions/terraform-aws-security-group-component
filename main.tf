module "security_group" {
  source = "./module"

  for_each = var.security_group_map

  security_group   = lookup(each.value, "security_group", null)
  rules            = lookup(each.value, "rules", null)
  egress_rules     = lookup(each.value, "egress_rules", null)
  ingress_rules    = lookup(each.value, "ingress_rules", null)
  rules_exclusive  = lookup(each.value, "rules_exclusive", null)
  vpc_associations = lookup(each.value, "vpc_associations", null)
}
