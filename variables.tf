variable "policy_set_definitions" {
  description = <<EOT
Map of policy_set_definitions, attributes below
Required:
    - display_name
    - name
    - policy_type
    - policy_definition_reference (block):
        - parameter_values (optional)
        - policy_definition_id (required)
        - policy_group_names (optional)
        - reference_id (optional)
        - version (optional)
Optional:
    - description
    - metadata
    - parameters
    - policy_definition_group (block):
        - additional_metadata_resource_id (optional)
        - category (optional)
        - description (optional)
        - display_name (optional)
        - name (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    display_name = string
    name         = string
    policy_type  = string
    description  = optional(string)
    metadata     = optional(string)
    parameters   = optional(string)
    policy_definition_reference = list(object({
      parameter_values     = optional(string)
      policy_definition_id = string
      policy_group_names   = optional(set(string))
      reference_id         = optional(string)
      version              = optional(string)
    }))
    policy_definition_group = optional(list(object({
      additional_metadata_resource_id = optional(string)
      category                        = optional(string)
      description                     = optional(string)
      display_name                    = optional(string)
      name                            = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.policy_set_definitions : (
        length(v.policy_definition_reference) >= 1
      )
    ])
    error_message = "Each policy_definition_reference list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.policy_set_definitions : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.policy_set_definitions : (
        contains(["BuiltIn", "Custom", "NotSpecified", "Static"], v.policy_type)
      )
    ])
    error_message = "must be one of: BuiltIn, Custom, NotSpecified, Static"
  }
  validation {
    condition = alltrue([
      for k, v in var.policy_set_definitions : (
        length(v.display_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.policy_set_definitions : (
        v.metadata == null || (can(jsondecode(v.metadata)))
      )
    ])
    error_message = "must be valid JSON"
  }
  validation {
    condition = alltrue([
      for k, v in var.policy_set_definitions : (
        v.parameters == null || (can(jsondecode(v.parameters)))
      )
    ])
    error_message = "must be valid JSON"
  }
  validation {
    condition = alltrue([
      for k, v in var.policy_set_definitions : (
        alltrue([for item in v.policy_definition_reference : (item.parameter_values == null || (can(jsondecode(item.parameter_values))))])
      )
    ])
    error_message = "must be valid JSON"
  }
  validation {
    condition = alltrue([
      for k, v in var.policy_set_definitions : (
        alltrue([for item in v.policy_definition_reference : (item.policy_group_names == null || (alltrue([for x in item.policy_group_names : length(x) > 0])))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.policy_set_definitions : (
        alltrue([for item in v.policy_definition_reference : (item.version == null || (can(regex("^([1-9]\\d*)\\.(\\d+|\\*)(\\.\\*(-preview)?)?$", item.version))))])
      )
    ])
    error_message = "version must match `{major}.{minor}[.*][-preview]` where each segment is a number or an asterisk. The major version number must be greater than zero and `-preview` is optional."
  }
  validation {
    condition = alltrue([
      for k, v in var.policy_set_definitions : (
        v.policy_definition_group == null || alltrue([for item in v.policy_definition_group : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.policy_set_definitions : (
        v.policy_definition_group == null || alltrue([for item in v.policy_definition_group : (item.display_name == null || (length(item.display_name) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.policy_set_definitions : (
        v.policy_definition_group == null || alltrue([for item in v.policy_definition_group : (item.category == null || (length(item.category) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.policy_set_definitions : (
        v.policy_definition_group == null || alltrue([for item in v.policy_definition_group : (item.description == null || (length(item.description) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.policy_set_definitions : (
        v.policy_definition_group == null || alltrue([for item in v.policy_definition_group : (item.additional_metadata_resource_id == null || (length(item.additional_metadata_resource_id) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

