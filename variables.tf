variable "location" {
  description = "Azure region where backend resources will be deployed."
  type        = string

  validation {
    condition     = contains(["uksouth", "ukwest", "northeurope"], var.location)
    error_message = "Location must be one of: uksouth, ukwest, northeurope."
  }
}

variable "tags" {
  description = "Standard tags applied to Azure resources."
  type        = map(string)

  validation {
    condition     = contains(keys(var.tags), "environment") && contains(keys(var.tags), "owner") && contains(keys(var.tags), "project")
    error_message = "Tags must include: environment, owner, and project."
  }
}