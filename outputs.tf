output "security_group_security_group_arns" {
  value       = { for security_group in keys(module.security_group) : security_group => module.security_group[security_group].security_group_arn }
  description = "ARN of the security group."
}

output "security_group_security_group_ids" {
  value       = { for security_group in keys(module.security_group) : security_group => module.security_group[security_group].security_group_id }
  description = "ID of the security group."
}

output "security_group_security_group_owner_ids" {
  value       = { for security_group in keys(module.security_group) : security_group => module.security_group[security_group].security_group_owner_id }
  description = "Owner ID."
}

output "security_group_security_group_names" {
  value       = { for security_group in keys(module.security_group) : security_group => module.security_group[security_group].security_group_name }
  description = "Name of the security group."
}

output "security_group_security_group_vpc_ids" {
  value       = { for security_group in keys(module.security_group) : security_group => module.security_group[security_group].security_group_vpc_id }
  description = "VPC ID of the security group."
}

output "security_group_security_group_tags_all" {
  value       = { for security_group in keys(module.security_group) : security_group => module.security_group[security_group].security_group_tags_all }
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "security_group_rule_ids" {
  value       = { for rule in keys(module.security_group) : rule => module.security_group[rule].rule_ids }
  description = "ID of the security group rule."
}

output "security_group_rule_security_group_rule_ids" {
  value       = { for rule in keys(module.security_group) : rule => module.security_group[rule].rule_security_group_rule_ids }
  description = "AWS security group rule IDs when each legacy resource has a single source or destination; otherwise empty."
}

output "security_group_ingress_rule_arns" {
  value       = { for ingress_rule in keys(module.security_group) : ingress_rule => module.security_group[ingress_rule].ingress_rule_arns }
  description = "The Amazon Resource Name (ARN) of the security group rule."
}

output "security_group_ingress_rule_ids" {
  value       = { for ingress_rule in keys(module.security_group) : ingress_rule => module.security_group[ingress_rule].ingress_rule_ids }
  description = "The ID of the security group rule."
}

output "security_group_ingress_rule_tags_all" {
  value       = { for ingress_rule in keys(module.security_group) : ingress_rule => module.security_group[ingress_rule].ingress_rule_tags_all }
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "security_group_egress_rule_arns" {
  value       = { for egress_rule in keys(module.security_group) : egress_rule => module.security_group[egress_rule].egress_rule_arns }
  description = "The Amazon Resource Name (ARN) of the security group rule."
}

output "security_group_egress_rule_ids" {
  value       = { for egress_rule in keys(module.security_group) : egress_rule => module.security_group[egress_rule].egress_rule_ids }
  description = "The ID of the security group rule."
}

output "security_group_egress_rule_tags_all" {
  value       = { for egress_rule in keys(module.security_group) : egress_rule => module.security_group[egress_rule].egress_rule_tags_all }
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "security_group_vpc_association_states" {
  value       = { for vpc_association in keys(module.security_group) : vpc_association => module.security_group[vpc_association].vpc_association_states }
  description = "States of the VPC associations."
}
