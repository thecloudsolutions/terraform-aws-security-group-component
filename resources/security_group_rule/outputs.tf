output "id" {
  value       = aws_security_group_rule.this.id
  description = "ID of the security group rule."
}

output "security_group_rule_id" {
  value       = aws_security_group_rule.this.security_group_rule_id
  description = "AWS security group rule ID when the resource has a single source or destination; otherwise empty."
}
