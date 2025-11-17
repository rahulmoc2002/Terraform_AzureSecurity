terraform {
  required_providers {
    azuread = {
      source  = "hashicorp/azuread"
      version = var.azuread_provider_version
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = var.azurerm_provider_version
    }
  }
  required_version = ">= 1.0.0"
}

provider "azuread" {}

provider "azurerm" {
  features {}
}
