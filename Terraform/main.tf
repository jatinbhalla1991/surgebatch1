terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
}

module "vnet" {
  source              = "./modules/vnet"
  vnet_name           = "vnet-surge-01"
  address_space       = ["10.0.0.0/16"]
  subnet_name         = "snet-default"
  subnet_prefixes     = ["10.0.1.0/24"]
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
}

module "acr" {
  source              = "./modules/acr"
  acr_name            = var.acr_name
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
}

module "storage" {
  source               = "./modules/storage"
  storage_account_name = var.storage_account_name
  location             = azurerm_resource_group.main.location
  resource_group_name  = azurerm_resource_group.main.name
}

module "aks" {
  source              = "./modules/aks"
  cluster_name        = "aks-surge-01"
  dns_prefix          = "akssurge01"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
}

module "jenkins_vms" {
  source              = "./modules/linux_vm"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  subnet_id           = module.vnet.subnet_id
  ssh_public_key_path = var.ssh_public_key_path

  vms = {
    jenkins_master = {
      vm_name        = "vm-jenkins-master"
      vm_size        = "Standard_B2s"
      admin_username = "azureuser"
    }
    jenkins_agent = {
      vm_name        = "vm-jenkins-agent"
      vm_size        = "Standard_B2s"
      admin_username = "azureuser"
    }
  }
}
