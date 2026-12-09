variable "sentinel_alert_rule_anomaly_built_ins" {
  description = <<EOT
Map of sentinel_alert_rule_anomaly_built_ins, attributes below
Required:
    - enabled
    - log_analytics_workspace_id
    - mode
Optional:
    - display_name
    - name
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    enabled                    = bool
    log_analytics_workspace_id = string
    mode                       = string
    display_name               = optional(string)
    name                       = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_anomaly_built_ins : (
        v.name == null || (length(v.name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_anomaly_built_ins : (
        v.display_name == null || (length(v.display_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_anomaly_built_ins : (
        contains(["Flighting", "Production"], v.mode)
      )
    ])
    error_message = "must be one of: Flighting, Production"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

