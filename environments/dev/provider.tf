terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.68.0"
    }
  }
  # backend "azurerm" {
  #   resource_group_name  = "rg-terraform-state"
  #   storage_account_name = "saterraformstate0007"
  #   container_name       = "tfstate"
  #   key                  = "tcs.dev.tfstate"

  # }
}

provider "azurerm" {
  features {}

}