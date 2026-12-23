variable "resource_group_name" { default = "rg-surge-assignment2" }
variable "location" { default = "East US" }
variable "acr_name" { default = "acrsurgeassign2026" }      # Must be globally unique
variable "storage_account_name" { default = "stsurgeassign2026" } # Must be globally unique (3-24 lowercase alphanumeric)
variable "ssh_public_key_path" { default = "~/.ssh/id_rsa.pub" }
