output "user_ids" {
  value = {
    for k, v in azuread_user.users : k => v.id
  }
}

output "group_ids" {
  value = {
    for k, v in azuread_group.groups : k => v.id
  }
}

output "role_assignments" {
  value = azurerm_role_assignment.rbac
}
