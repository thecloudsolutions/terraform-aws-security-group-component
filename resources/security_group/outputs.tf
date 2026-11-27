output "arn" {
  value       = aws_security_group.this.arn
  description = "ARN of the security group."
}

output "id" {
  value       = aws_security_group.this.id
  description = "ID of the security group."
}

output "name" {
  value       = aws_security_group.this.name
  description = "Name of the security group."
}

output "vpc_id" {
  value       = aws_security_group.this.vpc_id
  description = "VPC ID of the security group."
}

output "owner_id" {
  value       = aws_security_group.this.owner_id
  description = "Owner ID."
}

output "tags_all" {
  value       = aws_security_group.this.tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}
