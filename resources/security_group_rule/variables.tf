variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource is managed. Defaults to the Region set in the provider configuration."
}

variable "from_port" {
  type        = number
  description = "(Required) Start port (or ICMP type number if protocol is \"icmp\" or \"icmpv6\")."
}

variable "protocol" {
  type        = string
  description = "(Required) Protocol. If not icmp, icmpv6, tcp, udp, or all use the protocol number"
}

variable "security_group_id" {
  type        = string
  description = "(Required) Security group to apply this rule to."
}

variable "to_port" {
  type        = number
  description = "(Required) End port (or ICMP code if protocol is \"icmp\")."
}

variable "type" {
  type        = string
  description = "(Required) Type of rule being created. Valid options are ingress (inbound) or egress (outbound)."
}

variable "cidr_blocks" {
  type        = list(string)
  default     = null
  description = "(Optional) List of CIDR blocks. Cannot be specified with source_security_group_id or self."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) Description of the rule."
}

variable "ipv6_cidr_blocks" {
  type        = list(string)
  default     = null
  description = "(Optional) List of IPv6 CIDR blocks. Cannot be specified with source_security_group_id or self."
}

variable "prefix_list_ids" {
  type        = list(string)
  default     = null
  description = "(Optional) List of Prefix List IDs."
}

variable "self" {
  type        = bool
  default     = null
  description = "(Optional) Whether the security group itself will be added as a source to this ingress rule. Cannot be specified with cidr_blocks, ipv6_cidr_blocks, or source_security_group_id."
}

variable "source_security_group_id" {
  type        = string
  default     = null
  description = "(Optional) Security group id to allow access to/from, depending on the type. Cannot be specified with cidr_blocks, ipv6_cidr_blocks, or self."
}

variable "timeouts" {
  type = object({
    # (Default 5m) How long to wait for a security group rule to be created.
    create = optional(string)
  })
  default     = null
  description = "(Optional) Timeouts for the service."
}
