# Azure Virtual Machine Module

This module provisions a basic Azure virtual machine using the
[`azurerm` provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest).

## Usage

```hcl
module "vm" {
  source  = "git::https://example.com/terraform-module-azure-vm.git"

  name            = "example-vm"
  location        = "eastus"
  resource_group  = "rg-vm"
  subnet_id       = "<subnet-id>"
  instance_type   = "Standard_B1s"
  storage_account_name = "storageaccount"
  storage_os_disk = {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.1 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >=3.104.0 |
| <a name="requirement_tls"></a> [tls](#requirement\_tls) | >=4.0.5 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | >=3.104.0 |
| <a name="provider_tls"></a> [tls](#provider\_tls) | >=4.0.5 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [azurerm_network_interface.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/network_interface) | resource |
| [azurerm_public_ip.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip) | resource |
| [azurerm_ssh_public_key.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/ssh_public_key) | resource |
| [azurerm_storage_blob.example](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/storage_blob) | resource |
| [azurerm_virtual_machine.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_machine) | resource |
| [tls_private_key.this](https://registry.terraform.io/providers/hashicorp/tls/latest/docs/resources/private_key) | resource |
| [azurerm_ssh_public_key.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/ssh_public_key) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_ami_configuration"></a> [ami\_configuration](#input\_ami\_configuration) | AMI to use for the instance | `map(string)` | <pre>{<br>  "offer": "0001-com-ubuntu-server-jammy",<br>  "publisher": "Canonical",<br>  "sku": "22_04-lts",<br>  "version": "latest"<br>}</pre> | no |
| <a name="input_associate_public_ip_address"></a> [associate\_public\_ip\_address](#input\_associate\_public\_ip\_address) | Whether to associate a public IP address with an instance in a VPC | `bool` | `false` | no |
| <a name="input_container_keys_name"></a> [container\_keys\_name](#input\_container\_keys\_name) | Container to store SSH keys | `string` | `null` | no |
| <a name="input_create_elastic_ip"></a> [create\_elastic\_ip](#input\_create\_elastic\_ip) | Create and associate with an Elastic IP address | `bool` | `false` | no |
| <a name="input_create_key_pair"></a> [create\_key\_pair](#input\_create\_key\_pair) | Provides an EC2 key pair resource. A key pair is used to control login access to EC2 instances | `bool` | `true` | no |
| <a name="input_custom_data"></a> [custom\_data](#input\_custom\_data) | User data to provide when launching the instance | `string` | `null` | no |
| <a name="input_delete_on_termination"></a> [delete\_on\_termination](#input\_delete\_on\_termination) | Whether a disk should be deleted on machine termination | `bool` | `true` | no |
| <a name="input_instance_type"></a> [instance\_type](#input\_instance\_type) | The instance type to use for the instance | `string` | n/a | yes |
| <a name="input_key_name"></a> [key\_name](#input\_key\_name) | Key name of the Key Pair to use for the instance. See create\_key\_pair to create a key through the module or pass in the name of an existing key | `string` | `null` | no |
| <a name="input_location"></a> [location](#input\_location) | The region where the vm should be deployed | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Instance name | `string` | n/a | yes |
| <a name="input_resource_group"></a> [resource\_group](#input\_resource\_group) | The resource group where the resource should be created | `string` | n/a | yes |
| <a name="input_storage_account_name"></a> [storage\_account\_name](#input\_storage\_account\_name) | The name of the storage account | `string` | n/a | yes |
| <a name="input_storage_data_disk"></a> [storage\_data\_disk](#input\_storage\_data\_disk) | Additional disks devices to attach to the instance | `list(map(any))` | `[]` | no |
| <a name="input_storage_os_disk"></a> [storage\_os\_disk](#input\_storage\_os\_disk) | Customize details about the os storage disk of the instance | `map(any)` | n/a | yes |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | VPC Subnet ID to launch in | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | A mapping of tags to assign to the resources | `map(string)` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_id"></a> [id](#output\_id) | The ID of the instance |
| <a name="output_identity"></a> [identity](#output\_identity) | The Identity of the instance |
| <a name="output_network_interface_id"></a> [network\_interface\_id](#output\_network\_interface\_id) | Id of the network interface associated with the VM |
| <a name="output_private_ip"></a> [private\_ip](#output\_private\_ip) | The private IP address assigned to the instance |
| <a name="output_public_ip"></a> [public\_ip](#output\_public\_ip) | The public IP address assigned to the instance |
