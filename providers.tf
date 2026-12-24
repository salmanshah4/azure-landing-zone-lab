terraform {
  required_version = ">= 1.9"
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" }
  }
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-syed"
    storage_account_name = "sttfstatesyed17872"
    container_name       = "tfstate"
    key                  = "landingzone.tfstate"
    use_oidc             = true
  }
}

provider "azurerm" {
  features {}
  use_oidc = true
}

provider "azurerm" {
  alias = "corp"
  features {}
  use_oidc        = true
  subscription_id = var.corp_subscription_id
}
