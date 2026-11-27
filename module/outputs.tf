output "security_group_arn" {
  value       = var.security_group != null ? module.security_group[0].arn : null
  description = "ARN of the security group."
}

output "security_group_id" {
  value       = var.security_group != null ? module.security_group[0].id : null
  description = "ID of the security group."

  # Wait for VPC associations before consumers attach or reference the group.
  depends_on = [module.vpc_association]
}

output "security_group_name" {
  value       = var.security_group != null ? module.security_group[0].name : null
  description = "Name of the security group."
}

output "security_group_vpc_id" {
  value       = var.security_group != null ? module.security_group[0].vpc_id : null
  description = "VPC ID of the security group."
}

output "security_group_owner_id" {
  value       = var.security_group != null ? module.security_group[0].owner_id : null
  description = "Owner ID."
}

output "security_group_tags_all" {
  value       = var.security_group != null ? module.security_group[0].tags_all : null
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "rule_ids" {
  value       = { for rule in keys(module.rule) : rule => module.rule[rule].id }
  description = "ID of the security group rule."
}

output "rule_security_group_rule_ids" {
  value       = { for rule in keys(module.rule) : rule => module.rule[rule].security_group_rule_id }
  description = "AWS security group rule IDs when each legacy resource has a single source or destination; otherwise empty."
}

output "ingress_rule_arns" {
  value       = { for ingress_rule in keys(module.ingress_rule) : ingress_rule => module.ingress_rule[ingress_rule].arn }
  description = "The Amazon Resource Name (ARN) of the security group rule."
}

output "ingress_rule_ids" {
  value       = { for ingress_rule in keys(module.ingress_rule) : ingress_rule => module.ingress_rule[ingress_rule].security_group_rule_id }
  description = "The ID of the security group rule."
}

output "ingress_rule_tags_all" {
  value       = { for ingress_rule in keys(module.ingress_rule) : ingress_rule => module.ingress_rule[ingress_rule].tags_all }
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "egress_rule_arns" {
  value       = { for egress_rule in keys(module.egress_rule) : egress_rule => module.egress_rule[egress_rule].arn }
  description = "The Amazon Resource Name (ARN) of the security group rule."
}

output "egress_rule_ids" {
  value       = { for egress_rule in keys(module.egress_rule) : egress_rule => module.egress_rule[egress_rule].security_group_rule_id }
  description = "The ID of the security group rule."
}

output "egress_rule_tags_all" {
  value       = { for egress_rule in keys(module.egress_rule) : egress_rule => module.egress_rule[egress_rule].tags_all }
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "vpc_association_states" {
  value       = { for vpc_association in keys(module.vpc_association) : vpc_association => module.vpc_association[vpc_association].state }
  description = "States of the VPC associations."
}
