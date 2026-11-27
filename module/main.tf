module "security_group" {
  source = "../resources/security_group"

  count = var.security_group != null ? 1 : 0

  region                 = lookup(var.security_group, "region", null)
  description            = lookup(var.security_group, "description", null)
  egress                 = lookup(var.security_group, "egress", null)
  ingress                = lookup(var.security_group, "ingress", null)
  name_prefix            = lookup(var.security_group, "name_prefix", null)
  name                   = lookup(var.security_group, "name", null)
  revoke_rules_on_delete = lookup(var.security_group, "revoke_rules_on_delete", null)
  vpc_id                 = lookup(var.security_group, "vpc_id", null)
  timeouts               = lookup(var.security_group, "timeouts", null)

  tags = lookup(var.security_group, "tags", null)
}

module "rule" {
  source = "../resources/security_group_rule"

  for_each = { for index, rule in flatten([
    for rule in flatten([
      for rule in var.rules : (
        rule.type == "ingress_egress" || rule.type == "egress_ingress" ? [
          merge(rule, { type = "ingress" }),
          merge(rule, { type = "egress" })
        ] : [rule]
      )
      ]) : (
      length(rule.source_security_group_ids) > 0 ? [
        for security_group_id in rule.source_security_group_ids : merge(rule, { source_security_group_id = security_group_id })
      ] : [rule]
    )
  ]) : index => rule }

  security_group_id = try(each.value.security_group_id, null) != null ? each.value.security_group_id : module.security_group[0].id
  region            = try(each.value.region, null) != null ? each.value.region : each.value.security_group_id == null ? try(var.security_group.region, null) : null

  from_port                = each.value.from_port
  protocol                 = each.value.protocol
  to_port                  = each.value.to_port
  type                     = each.value.type
  cidr_blocks              = lookup(each.value, "cidr_blocks", null)
  description              = lookup(each.value, "description", null)
  ipv6_cidr_blocks         = lookup(each.value, "ipv6_cidr_blocks", null)
  prefix_list_ids          = lookup(each.value, "prefix_list_ids", null)
  self                     = lookup(each.value, "self", null)
  source_security_group_id = lookup(each.value, "source_security_group_id", null)
  timeouts                 = lookup(each.value, "timeouts", null)

  depends_on = [module.vpc_association]
}

module "egress_rule" {
  source = "../resources/security_group_egress_rule"

  for_each = { for rule in flatten([
    for custom_name, rule in { for rule in concat(
      [for custom_name, rule in var.egress_rules : merge(rule, { custom_name = custom_name })],
      [for custom_name, rule in var.ingress_rules : merge(rule, { custom_name = custom_name })]
      ) : rule.custom_name => rule
      if lookup({ ingress = false, egress = true, ingress_egress = true, egress_ingress = true }, rule.type)
      } : (
      length(rule.referenced_security_group_ids) > 0 ? [
        for index, security_group_id in rule.referenced_security_group_ids : merge(rule, {
          custom_name                  = "${custom_name}-${index}"
          referenced_security_group_id = security_group_id
        })
      ] : [rule]
    )
  ]) : rule.custom_name => rule }

  security_group_id = try(each.value.security_group_id, null) != null ? each.value.security_group_id : module.security_group[0].id
  region            = try(each.value.region, null) != null ? each.value.region : each.value.security_group_id == null ? try(var.security_group.region, null) : null

  ip_protocol                  = each.value.ip_protocol
  cidr_ipv4                    = lookup(each.value, "cidr_ipv4", null)
  cidr_ipv6                    = lookup(each.value, "cidr_ipv6", null)
  description                  = lookup(each.value, "description", null)
  from_port                    = lookup(each.value, "from_port", null)
  prefix_list_id               = lookup(each.value, "prefix_list_id", null)
  referenced_security_group_id = try(each.value.referenced_security_group_id, null) != null ? each.value.referenced_security_group_id : each.value.self ? (each.value.security_group_id != null ? each.value.security_group_id : module.security_group[0].id) : null
  to_port                      = lookup(each.value, "to_port", null)

  tags = lookup(each.value, "tags", null)

  depends_on = [module.vpc_association]
}

module "ingress_rule" {
  source = "../resources/security_group_ingress_rule"

  for_each = { for rule in flatten([
    for custom_name, rule in { for rule in concat(
      [for custom_name, rule in var.ingress_rules : merge(rule, { custom_name = custom_name })],
      [for custom_name, rule in var.egress_rules : merge(rule, { custom_name = custom_name })]
      ) : rule.custom_name => rule
      if lookup({ ingress = true, egress = false, ingress_egress = true, egress_ingress = true }, rule.type)
      } : (
      length(rule.referenced_security_group_ids) > 0 ? [
        for index, security_group_id in rule.referenced_security_group_ids : merge(rule, {
          custom_name                  = "${custom_name}-${index}"
          referenced_security_group_id = security_group_id
        })
      ] : [rule]
    )
  ]) : rule.custom_name => rule }

  security_group_id = try(each.value.security_group_id, null) != null ? each.value.security_group_id : module.security_group[0].id
  region            = try(each.value.region, null) != null ? each.value.region : each.value.security_group_id == null ? try(var.security_group.region, null) : null

  ip_protocol                  = each.value.ip_protocol
  cidr_ipv4                    = lookup(each.value, "cidr_ipv4", null)
  cidr_ipv6                    = lookup(each.value, "cidr_ipv6", null)
  description                  = lookup(each.value, "description", null)
  from_port                    = lookup(each.value, "from_port", null)
  prefix_list_id               = lookup(each.value, "prefix_list_id", null)
  referenced_security_group_id = try(each.value.referenced_security_group_id, null) != null ? each.value.referenced_security_group_id : each.value.self ? (each.value.security_group_id != null ? each.value.security_group_id : module.security_group[0].id) : null
  to_port                      = lookup(each.value, "to_port", null)

  tags = lookup(each.value, "tags", null)

  depends_on = [module.vpc_association]
}

module "rules_exclusive" {
  source = "../resources/security_group_rules_exclusive"

  count = var.rules_exclusive != null ? 1 : 0

  security_group_id = try(var.rules_exclusive.security_group_id, null) != null ? var.rules_exclusive.security_group_id : module.security_group[0].id
  region            = try(var.rules_exclusive.region, null) != null ? var.rules_exclusive.region : var.rules_exclusive.security_group_id == null ? try(var.security_group.region, null) : null

  egress_rule_ids = setunion(var.rules_exclusive.egress_rule_ids, flatten([
    for rule in [for custom_name in var.rules_exclusive.egress_rule_custom_names :
      { for rule in concat(
        [for rule_name, rule in var.egress_rules : merge(rule, { custom_name = rule_name })],
        [for rule_name, rule in var.ingress_rules : merge(rule, { custom_name = rule_name })]
        ) : rule.custom_name => rule
        if lookup({ ingress = false, egress = true, ingress_egress = true, egress_ingress = true }, rule.type)
      }[custom_name]
      ] : (
      length(rule.referenced_security_group_ids) > 0 ? [
        for index, security_group_id in rule.referenced_security_group_ids : module.egress_rule["${rule.custom_name}-${index}"].security_group_rule_id
      ] : [module.egress_rule[rule.custom_name].security_group_rule_id]
    )
  ]))

  ingress_rule_ids = setunion(var.rules_exclusive.ingress_rule_ids, flatten([
    for rule in [for custom_name in var.rules_exclusive.ingress_rule_custom_names :
      { for rule in concat(
        [for rule_name, rule in var.ingress_rules : merge(rule, { custom_name = rule_name })],
        [for rule_name, rule in var.egress_rules : merge(rule, { custom_name = rule_name })]
        ) : rule.custom_name => rule
        if lookup({ ingress = true, egress = false, ingress_egress = true, egress_ingress = true }, rule.type)
      }[custom_name]
      ] : (
      length(rule.referenced_security_group_ids) > 0 ? [
        for index, security_group_id in rule.referenced_security_group_ids : module.ingress_rule["${rule.custom_name}-${index}"].security_group_rule_id
      ] : [module.ingress_rule[rule.custom_name].security_group_rule_id]
    )
  ]))

  depends_on = [module.egress_rule, module.ingress_rule]
}

module "vpc_association" {
  source = "../resources/security_group_vpc_association"

  for_each = var.vpc_associations

  security_group_id = try(each.value.security_group_id, null) != null ? each.value.security_group_id : module.security_group[0].id
  region            = try(each.value.region, null) != null ? each.value.region : each.value.security_group_id == null ? try(var.security_group.region, null) : null
  vpc_id            = each.value.vpc_id
  timeouts          = lookup(each.value, "timeouts", null)
}
