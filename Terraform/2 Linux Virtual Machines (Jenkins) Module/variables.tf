variable "vms" {
  description = "Map of Jenkins VMs to provision"
  type = map(object({
    vm_name        = string
    vm_size        = string
    admin_username = string
  }))
}
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "subnet_id" { type = string }
variable "ssh_public_key_path" { type = string }
