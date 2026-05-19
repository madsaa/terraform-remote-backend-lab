output "storage_account_name" {
  description = "Terraform state Storage Account name."
  value       = azurerm_storage_account.state.name
}

output "container_name" {
  description = "Terraform state container name."
  value       = azurerm_storage_container.tfstate.name
}