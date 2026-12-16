variable "oracle_autonomous_database_backups_lookup" {
  description = <<EOT
Map of oracle_autonomous_database_backups_lookup, attributes below
Required:
    - autonomous_database_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    autonomous_database_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_backups_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.autonomous_database_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

