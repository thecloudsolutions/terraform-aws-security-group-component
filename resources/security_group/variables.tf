variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource is managed. Defaults to the Region set in the provider configuration."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional, Forces new resource) Security group description. Defaults to Managed by Terraform. Cannot be \"\". NOTE: This field maps to the AWS GroupDescription attribute, for which there is no Update API. If you'd like to classify your security groups in a way that can be updated, use tags."
}

variable "egress" {
  type = list(object({
    # (Required) Start port (or ICMP type number if protocol is icmp)
    from_port = number

    # (Required) End range port (or ICMP code if protocol is icmp).
    to_port = number

    # (Required) Protocol. If you select a protocol of -1 (semantically equivalent to all, which is not a valid value here), you must specify a from_port and to_port equal to 0. The supported values are defined in the IpProtocol argument in the IpPermission API reference. This argument is normalized to a lowercase value to match the AWS API requirement when using Terraform 0.12.x and above. Please make sure that the value of the protocol is specified as lowercase when used with older version of Terraform to avoid issues during upgrade.
    protocol = string

    # (Optional) List of CIDR blocks.
    cidr_blocks = optional(list(string))

    # (Optional) Description of this egress rule.
    description = optional(string)

    # (Optional) List of IPv6 CIDR blocks.
    ipv6_cidr_blocks = optional(list(string))

    # (Optional) List of Prefix List IDs.
    prefix_list_ids = optional(list(string))

    # (Optional) List of security group Group Names if using EC2-Classic, or Group IDs if using a VPC.
    security_groups = optional(list(string))

    # (Optional) Whether the security group itself will be added as a source to this egress rule.
    self = optional(bool)
  }))
  default     = []
  description = "(Optional, VPC only) Configuration block for egress rules. Can be specified multiple times for each egress rule. Each egress block supports fields documented below."
}

variable "ingress" {
  type = list(object({
    # (Required) Start port (or ICMP type number if protocol is icmp or icmpv6).
    from_port = number

    # (Required) End range port (or ICMP code if protocol is icmp).
    to_port = number

    # (Required) Protocol. If you select a protocol of -1 (semantically equivalent to all, which is not a valid value here), you must specify a from_port and to_port equal to 0. The supported values are defined in the IpProtocol argument on the IpPermission API reference. This argument is normalized to a lowercase value to match the AWS API requirement when using with Terraform 0.12.x and above, please make sure that the value of the protocol is specified as lowercase when using with older version of Terraform to avoid an issue during upgrade.
    protocol = string

    # (Optional) List of CIDR blocks.
    cidr_blocks = optional(list(string))

    # (Optional) Description of this ingress rule.
    description = optional(string)

    # (Optional) List of IPv6 CIDR blocks.
    ipv6_cidr_blocks = optional(list(string))

    # (Optional) List of Prefix List IDs.
    prefix_list_ids = optional(list(string))

    # (Optional) List of security group Group Names if using EC2-Classic, or Group IDs if using a VPC.
    security_groups = optional(list(string))

    # (Optional) Whether the security group itself will be added as a source to this ingress rule.
    self = optional(bool)
  }))
  default     = []
  description = "(Optional) Configuration block for ingress rules. Can be specified multiple times for each ingress rule. Each ingress block supports fields documented below."
}

variable "name_prefix" {
  type        = string
  default     = null
  description = "(Optional, Forces new resource) Creates a unique name beginning with the specified prefix. Conflicts with name."
}

variable "name" {
  type        = string
  default     = null
  description = "(Optional, Forces new resource) Name of the security group. If omitted, Terraform will assign a random, unique name."
}

variable "revoke_rules_on_delete" {
  type        = bool
  default     = false
  description = "Optional) Instruct Terraform to revoke all of the Security Groups attached ingress and egress rules before deleting the rule itself. This is normally not needed, however certain AWS services such as Elastic Map Reduce may automatically add required rules to security groups used with the service, and those rules may contain a cyclic dependency that prevent the security groups from being destroyed without removing the dependency first. Default false."
}

variable "vpc_id" {
  type        = string
  default     = null
  description = "(Optional, Forces new resource) VPC ID."
}

variable "timeouts" {
  type = object({
    # (Default 10m) How long to wait for a security group to be created.
    create = optional(string)

    # (Default 15m) How long to retry on DependencyViolation errors during security group deletion from lingering ENIs left by certain AWS services such as Elastic Load Balancing. NOTE: Lambda ENIs can take up to 45 minutes to delete, which is not affected by changing this customizable timeout (in version 2.31.0 and later of the Terraform AWS Provider) unless it is increased above 45 minutes.
    delete = optional(string)
  })
  default     = null
  description = "(Optional) Timeouts for the service."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) A map of tags assigned to all modules."
}
