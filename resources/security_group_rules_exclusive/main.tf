resource "aws_vpc_security_group_rules_exclusive" "this" {
  region            = var.region
  egress_rule_ids   = var.egress_rule_ids
  ingress_rule_ids  = var.ingress_rule_ids
  security_group_id = var.security_group_id
}
