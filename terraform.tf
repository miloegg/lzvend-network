terraform {
  required_version = ">= 1.10"
  required_providers {
    azapi = {
      source  = "Azure/azapi"
      version = "~> 2.2"
    }
    time = {
      source  = "hashicorp/time"
      version = "~> 0.9"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
  backend "azurerm" {}
}

provider "azurerm" {
  features {}
}

data "terraform_remote_state" "alz_output" {
  backend = "azurerm"

  config = {
    resource_group_name  = "rg-bdonprd3-nprd3-state-southeastasia-007"
    storage_account_name = "stobdonprsou007gkgs"
    container_name       = "nprd3-tfstate"
    key                  = "terraform.tfstate"
    subscription_id      = "1543411c-a55d-46d6-93bf-2e585fd51376"
  }
}