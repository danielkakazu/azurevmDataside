resource "azurerm_network_interface" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group

  ip_configuration {
    name                          = var.name
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.associate_public_ip_address ? azurerm_public_ip.this["true"].id : null
  }

  tags = local.tags
}

resource "azurerm_virtual_machine" "this" {
  name                          = var.name
  location                      = var.location
  resource_group_name           = var.resource_group
  network_interface_ids         = [azurerm_network_interface.this.id]
  vm_size                       = var.instance_type
  delete_os_disk_on_termination = var.delete_on_termination

  dynamic "storage_image_reference" {
    for_each = [var.ami_configuration]
    content {
      publisher = lookup(storage_image_reference.value, "publisher", "Canonical")
      offer     = lookup(storage_image_reference.value, "offer", "0001-com-ubuntu-server-jammy")
      sku       = lookup(storage_image_reference.value, "sku", "22_04-lts")
      version   = lookup(storage_image_reference.value, "version", "latest")
    }
  }

  identity {
    type = "SystemAssigned"
  }

  dynamic "storage_os_disk" {
    for_each = [var.storage_os_disk]
    content {
      name              = var.name
      caching           = lookup(storage_os_disk.value, "caching", null)
      disk_size_gb      = lookup(storage_os_disk.value, "disk_size_gb", null)
      os_type           = lookup(storage_os_disk.value, "os_type", null)
      managed_disk_type = lookup(storage_os_disk.value, "managed_disk_type", null)
      create_option     = lookup(storage_os_disk.value, "create_option", "FromImage")
    }
  }

  dynamic "storage_data_disk" {
    for_each = var.storage_data_disk
    content {
      name              = var.name
      lun               = lookup(storage_data_disk, "lun", null)
      disk_size_gb      = lookup(storage_data_disk.value, "disk_size_gb", null)
      managed_disk_type = lookup(storage_data_disk.value, "managed_disk_type", null)
      create_option     = lookup(storage_data_disk.value, "create_option", "FromImage")
    }
  }

  os_profile {
    computer_name  = var.name
    admin_username = "ubuntu"
    custom_data    = var.custom_data
  }

  os_profile_linux_config {
    disable_password_authentication = true
    ssh_keys {
      key_data = var.create_key_pair == true ? tls_private_key.this["true"].public_key_openssh : data.azurerm_ssh_public_key.this["true"].public_key
      path     = "/home/ubuntu/.ssh/authorized_keys"
    }
  }

  tags = local.tags

}
