
resource "azuread_user" "users" {
  for_each            = { for u in var.users : u.user_principal_name => u }
  user_principal_name = each.value.user_principal_name
  display_name        = each.value.display_name
  password            = each.value.password
  force_password_change = false
}




resource "azuread_group" "groups" {
  for_each = { for g in var.groups : g.name => g }

  display_name = each.value.name
  description  = each.value.description
  security_enabled = true

  members = []
}



resource "azuread_group_member" "membership" {
  for_each = {
    for u in var.users :
    "${u.user_principal_name}-${var.groups[0].name}" => {
      user_object_id  = azuread_user.users[u.user_principal_name].id
      group_object_id = azuread_group.groups[var.groups[0].name].id
    }
  }

  group_object_id = each.value.group_object_id
  member_object_id = each.value.user_object_id
}



resource "azurerm_role_assignment" "rbac" {
  for_each = { for r in var.role_assignments :
    "${r.principal_id}-${r.role_definition_name}" => r
  }

  principal_id         = each.value.principal_id
  role_definition_name = each.value.role_definition_name
  scope                = each.value.scope
}
