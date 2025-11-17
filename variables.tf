variable "azuread_provider_version" {
  type = string
}

variable "azurerm_provider_version" {
  type = string
}

variable "users" {
  type = list(object({
    user_principal_name = string
    display_name        = string
    password            = string
  }))
}

variable "groups" {
  type = list(object({
    name        = string
    description = string
  }))
}

variable "role_assignments" {
  type = list(object({
    principal_id         = string
    role_definition_name = string
    scope                = string
  }))
}
