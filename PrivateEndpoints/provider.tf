terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.74.0"
    }
    twingate = {
      source  = "Twingate/twingate"
      version = "4.2.0"
    }
  }
  backend "azurerm" {
  }
}

provider "azurerm" {
  subscription_id                 = var.subscription_id
  resource_provider_registrations = "none"
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }
}

provider "twingate" {
  api_token = var.twingate_api_token
  network   = var.twingate_network
}
