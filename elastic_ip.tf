resource "azurerm_public_ip" "this" {
  for_each            = var.associate_public_ip_address == true ? toset(["true"]) : []
  name                = var.name
  resource_group_name = var.resource_group
  location            = var.location
  allocation_method   = var.create_elastic_ip == true ? "Static" : "Dynamic"
  sku                 = var.create_elastic_ip == true ? "Standard" : "Basic"
  tags                = local.tags
}
