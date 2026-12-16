variable "machine_learning_workspace_network_outbound_rule_private_endpoints" {
  description = <<EOT
Map of machine_learning_workspace_network_outbound_rule_private_endpoints, attributes below
Required:
    - name
    - service_resource_id
    - sub_resource_target
    - workspace_id
Optional:
    - spark_enabled
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name                = string
    service_resource_id = string
    sub_resource_target = string
    workspace_id        = string
    spark_enabled       = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_workspace_network_outbound_rule_private_endpoints : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_workspace_network_outbound_rule_private_endpoints : (
        can(regex("^(/[^/]+/[^/]+)+$", v.workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_workspace_network_outbound_rule_private_endpoints : (
        length(v.service_resource_id) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_workspace_network_outbound_rule_private_endpoints : (
        contains(["vault", "amlworkspace", "blob", "table", "queue", "file", "web", "dfs", "redisCache"], v.sub_resource_target)
      )
    ])
    error_message = "must be one of: \"vault\", \"amlworkspace\", \"blob\", \"table\", \"queue\", \"file\", \"web\", \"dfs\", \"redisCache\""
  }
}

