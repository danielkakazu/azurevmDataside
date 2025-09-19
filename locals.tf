locals {
  tags     = merge({ "Name" = var.name }, var.tags)
  key_name = var.key_name == null ? var.name : var.key_name
}
