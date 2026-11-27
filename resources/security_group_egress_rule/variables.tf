variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource is managed. Defaults to the Region set in the provider configuration."
}

variable "cidr_ipv4" {
  type        = string
  default     = null
  description = "(Optional) The destination IPv4 CIDR range."
}

variable "cidr_ipv6" {
  type        = string
  default     = null
  description = "(Optional) The destination IPv6 CIDR range."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) The security group rule description."
}

variable "from_port" {
  type        = number
  default     = null
  description = "(Optional) The start of port range for the TCP and UDP protocols, or an ICMP/ICMPv6 type."
}

variable "ip_protocol" {
  type        = string
  description = "(Required) The IP protocol name or number. Use -1 to specify all protocols. Note that if ip_protocol is set to -1, it translates to all protocols, all port ranges, and from_port and to_port values should not be defined."
}

variable "prefix_list_id" {
  type        = string
  default     = null
  description = "(Optional) The ID of the destination prefix list."
}

variable "referenced_security_group_id" {
  type        = string
  default     = null
  description = "(Optional) The destination security group that is referenced in the rule."
}

variable "security_group_id" {
  type        = string
  description = "(Required) The ID of the security group."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) A map of tags to assign to the resource. If configured with a provider default_tags configuration block present, tags with matching keys will overwrite those defined at the provider-level."
}

variable "to_port" {
  type        = number
  default     = null
  description = "(Optional) The end of port range for the TCP and UDP protocols, or an ICMP/ICMPv6 code."
}
