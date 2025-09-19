resource "tls_private_key" "this" {
  for_each  = var.create_key_pair == true ? toset(["true"]) : []
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "azurerm_storage_blob" "example" {
  for_each               = var.create_key_pair == true && var.container_keys_name != null ? toset(["true"]) : []
  name                   = "${local.key_name}.pem"
  storage_account_name   = var.storage_account_name
  storage_container_name = var.container_keys_name
  type                   = "Block"
  source_content         = tls_private_key.this["true"].private_key_pem

}

resource "azurerm_ssh_public_key" "this" {
  for_each            = var.create_key_pair == true ? toset(["true"]) : []
  name                = local.key_name
  resource_group_name = var.resource_group
  location            = var.location
  public_key          = tls_private_key.this["true"].public_key_openssh

}


data "azurerm_ssh_public_key" "this" {
  for_each            = var.create_key_pair != true ? toset(["true"]) : []
  name                = local.key_name
  resource_group_name = var.resource_group
}
