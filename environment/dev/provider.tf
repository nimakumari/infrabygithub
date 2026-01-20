terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.57.0"
    }
  }
}

provider "azurerm" {
  features {

  }
  subscription_id = "e983ccd0-e849-426c-bdbd-6b1579e3aae2"
}