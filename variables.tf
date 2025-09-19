variable "ami_configuration" {
  description = "AMI to use for the instance"
  type        = map(string)
  default = {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}

variable "storage_os_disk" {
  description = "Customize details about the os storage disk of the instance"
  type        = map(any)
}

variable "name" {
  description = "Instance name"
  type        = string
}

variable "location" {
  description = "The region where the vm should be deployed"
  type        = string
}

variable "resource_group" {
  description = "The resource group where the resource should be created"
  type        = string
}

variable "storage_account_name" {
  description = "The name of the storage account"
  type        = string
}

variable "instance_type" {
  description = "The instance type to use for the instance"
  type        = string
}

variable "key_name" {
  description = "Key name of the Key Pair to use for the instance. See create_key_pair to create a key through the module or pass in the name of an existing key"
  type        = string
  default     = null
}

variable "associate_public_ip_address" {
  description = "Whether to associate a public IP address with an instance in a VPC"
  type        = bool
  default     = false
}

variable "custom_data" {
  description = "User data to provide when launching the instance"
  type        = string
  default     = null
}

variable "subnet_id" {
  description = "VPC Subnet ID to launch in"
  type        = string
  default     = null
}

variable "delete_on_termination" {
  description = "Whether a disk should be deleted on machine termination"
  type        = bool
  default     = true
}

variable "storage_data_disk" {
  description = "Additional disks devices to attach to the instance"
  type        = list(map(any))
  default     = []
}

variable "create_elastic_ip" {
  description = "Create and associate with an Elastic IP address"
  type        = bool
  default     = false
}

variable "create_key_pair" {
  description = "Provides an EC2 key pair resource. A key pair is used to control login access to EC2 instances"
  type        = bool
  default     = true
}

variable "container_keys_name" {
  description = "Container to store SSH keys"
  type        = string
  default     = null
}

variable "tags" {
  description = "A mapping of tags to assign to the resources"
  type        = map(string)
  default     = null
}
