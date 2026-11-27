output "state" {
  value       = aws_vpc_security_group_vpc_association.this.state
  description = "State of the VPC association."
}
