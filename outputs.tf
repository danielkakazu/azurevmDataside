output "id" {
  description = "The ID of the instance"
  value       = azurerm_virtual_machine.this.id
}

output "identity" {
  description = "The Identity of the instance"
  value       = azurerm_virtual_machine.this.identity
}

output "public_ip" {
  description = "The public IP address assigned to the instance"
  value       = var.associate_public_ip_address == true ? azurerm_public_ip.this["true"].ip_address : null
}

output "private_ip" {
  description = "The private IP address assigned to the instance"
  value       = azurerm_network_interface.this.private_ip_address
}

output "network_interface_id" {
  description = "Id of the network interface associated with the VM"
  value       = azurerm_network_interface.this.id
}
