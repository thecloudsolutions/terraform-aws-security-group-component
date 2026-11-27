variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource is managed. Defaults to the Region set in the provider configuration."
}

variable "egress_rule_ids" {
  type        = set(string)
  description = "(Required) Egress rule IDs to retain. Egress rules not configured in this set will be removed."
}

variable "ingress_rule_ids" {
  type        = set(string)
  description = "(Required) Ingress rule IDs to retain. Ingress rules not configured in this set will be removed."
}

variable "security_group_id" {
  type        = string
  description = "(Required, Forces new resource) ID of the security group."
}
