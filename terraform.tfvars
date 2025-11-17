azuread_provider_version = "2.47.0"
azurerm_provider_version = "4.0.1"

users = [
  {
    user_principal_name = "dev1@mydomain.com"
    display_name        = "Developer One"
    password            = "Password123!"
  }
]

groups = [
  {
    name        = "Developers"
    description = "Group for developers"
  }
]

role_assignments = [
  {
    principal_id         = "OBJECT-ID-OF-USER-OR-GROUP"
    role_definition_name = "Reader"
    scope                = "/subscriptions/xxxx/resourceGroups/my-rg"
  }
]
