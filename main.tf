resource "azurerm_policy_set_definition" "policy_set_definitions" {
  for_each = var.policy_set_definitions

  display_name = each.value.display_name
  name         = each.value.name
  policy_type  = each.value.policy_type
  description  = each.value.description
  metadata     = each.value.metadata
  parameters   = each.value.parameters

  dynamic "policy_definition_reference" {
    for_each = each.value.policy_definition_reference
    content {
      parameter_values     = policy_definition_reference.value.parameter_values
      policy_definition_id = policy_definition_reference.value.policy_definition_id
      policy_group_names   = policy_definition_reference.value.policy_group_names
      reference_id         = policy_definition_reference.value.reference_id
      version              = policy_definition_reference.value.version
    }
  }

  dynamic "policy_definition_group" {
    for_each = each.value.policy_definition_group != null ? each.value.policy_definition_group : []
    content {
      additional_metadata_resource_id = policy_definition_group.value.additional_metadata_resource_id
      category                        = policy_definition_group.value.category
      description                     = policy_definition_group.value.description
      display_name                    = policy_definition_group.value.display_name
      name                            = policy_definition_group.value.name
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

