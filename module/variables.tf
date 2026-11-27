variable "security_group" {
  type = object({
    region      = optional(string)
    description = optional(string)

    egress = optional(list(object({
      from_port        = number
      to_port          = number
      protocol         = string
      cidr_blocks      = optional(list(string))
      description      = optional(string)
      ipv6_cidr_blocks = optional(list(string))
      prefix_list_ids  = optional(list(string))
      security_groups  = optional(list(string))
      self             = optional(bool)
    })), [])

    ingress = optional(list(object({
      from_port        = number
      to_port          = number
      protocol         = string
      cidr_blocks      = optional(list(string))
      description      = optional(string)
      ipv6_cidr_blocks = optional(list(string))
      prefix_list_ids  = optional(list(string))
      security_groups  = optional(list(string))
      self             = optional(bool)
    })), [])

    name_prefix            = optional(string)
    name                   = optional(string)
    revoke_rules_on_delete = optional(bool)
    vpc_id                 = optional(string)

    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))

    tags = optional(map(string))
  })

  default = null
}

variable "rules" {
  type = list(object({
    region                    = optional(string)
    from_port                 = number
    protocol                  = string
    to_port                   = number
    type                      = string
    security_group_id         = optional(string)
    cidr_blocks               = optional(list(string))
    description               = optional(string)
    ipv6_cidr_blocks          = optional(list(string))
    prefix_list_ids           = optional(list(string))
    self                      = optional(bool)
    source_security_group_id  = optional(string)
    source_security_group_ids = optional(list(string), [])

    timeouts = optional(object({
      create = optional(string)
    }))
  }))

  default = []
}

variable "egress_rules" {
  type = map(object({
    # Defaults to egress; ingress_egress and egress_ingress create both directions.
    type                          = optional(string, "egress")
    region                        = optional(string)
    ip_protocol                   = string
    security_group_id             = optional(string)
    cidr_ipv4                     = optional(string)
    cidr_ipv6                     = optional(string)
    description                   = optional(string)
    from_port                     = optional(number)
    prefix_list_id                = optional(string)
    referenced_security_group_id  = optional(string)
    referenced_security_group_ids = optional(list(string), [])
    self                          = optional(bool, false)
    tags                          = optional(map(string))
    to_port                       = optional(number)
  }))

  default = {}
}

variable "ingress_rules" {
  type = map(object({
    # Defaults to ingress; ingress_egress and egress_ingress create both directions.
    type                          = optional(string, "ingress")
    region                        = optional(string)
    ip_protocol                   = string
    security_group_id             = optional(string)
    cidr_ipv4                     = optional(string)
    cidr_ipv6                     = optional(string)
    description                   = optional(string)
    from_port                     = optional(number)
    prefix_list_id                = optional(string)
    referenced_security_group_id  = optional(string)
    referenced_security_group_ids = optional(list(string), [])
    self                          = optional(bool, false)
    tags                          = optional(map(string))
    to_port                       = optional(number)
  }))

  default = {}
}

variable "rules_exclusive" {
  type = object({
    region                    = optional(string)
    security_group_id         = optional(string)
    egress_rule_ids           = set(string)
    egress_rule_custom_names  = optional(set(string), [])
    ingress_rule_ids          = set(string)
    ingress_rule_custom_names = optional(set(string), [])
  })

  default     = null
  description = "Exclusive management of the target group's complete rule set. Custom names select entries that create the corresponding direction from either rule map, including their expanded rules. List bidirectional rules in both custom-name sets to retain both directions. Include every rule to retain; use with standalone modern rules, not inline or legacy rules."
}

variable "vpc_associations" {
  type = map(object({
    region            = optional(string)
    security_group_id = optional(string)
    vpc_id            = string

    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))

  default = {}
}
