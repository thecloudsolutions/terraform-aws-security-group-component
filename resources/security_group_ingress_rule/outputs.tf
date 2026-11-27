output "arn" {
  value       = aws_vpc_security_group_ingress_rule.this.arn
  description = "The Amazon Resource Name (ARN) of the security group rule."
}

output "security_group_rule_id" {
  value       = aws_vpc_security_group_ingress_rule.this.security_group_rule_id
  description = "The ID of the security group rule."
}

output "tags_all" {
  value       = aws_vpc_security_group_ingress_rule.this.tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}
