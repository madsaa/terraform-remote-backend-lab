terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

locals {
  region_map = {
    uksouth     = "uks"
    ukwest      = "ukw"
    northeurope = "neu"
  }

  region_short = local.region_map[var.location]

  env    = "lab"
  prefix = "terraform"
}

resource "azurerm_resource_group" "rg" {
  name     = "rg-${local.prefix}-${local.region_short}-${local.env}-state-01"
  location = var.location

  tags = var.tags
}

resource "azurerm_storage_account" "state" {
  name                     = "sttfstate${local.region_short}${local.env}01"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location

  account_tier             = "Standard"
  account_replication_type = "LRS"

  min_tls_version                 = "TLS1_2"
  public_network_access_enabled   = true
  shared_access_key_enabled       = true
  allow_nested_items_to_be_public = false

  tags = var.tags
}

resource "azurerm_storage_container" "tfstate" {
  name                  = "tfstate"
  storage_account_id    = azurerm_storage_account.state.id
  container_access_type = "private"
}