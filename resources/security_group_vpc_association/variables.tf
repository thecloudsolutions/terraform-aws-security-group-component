variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource is managed. Defaults to the Region set in the provider configuration."
}

variable "security_group_id" {
  type        = string
  description = "(Required, Forces new resource) ID of the security group."
}

variable "vpc_id" {
  type        = string
  description = "(Required, Forces new resource) ID of the VPC to associate with the security group."
}

variable "timeouts" {
  type = object({
    # (Default 5m) How long to wait for the association to be created.
    create = optional(string)

    # (Default 5m) How long to wait for the association to be deleted.
    delete = optional(string)
  })
  default     = null
  description = "(Optional) Timeouts for the service."
}
