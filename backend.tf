terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-uks-lab-state-01"
    storage_account_name = "sttfstateukslab01"
    container_name       = "tfstate"
    key                  = "terraform-remote-backend-lab.tfstate"
  }
}