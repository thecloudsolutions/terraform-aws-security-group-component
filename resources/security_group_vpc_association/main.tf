resource "aws_vpc_security_group_vpc_association" "this" {
  region            = var.region
  security_group_id = var.security_group_id
  vpc_id            = var.vpc_id

  dynamic "timeouts" {
    for_each = var.timeouts != null ? [var.timeouts] : []
    content {
      create = lookup(timeouts.value, "create", null)
      delete = lookup(timeouts.value, "delete", null)
    }
  }
}
