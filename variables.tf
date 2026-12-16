variable "cost_management_scheduled_actions" {
  description = <<EOT
Map of cost_management_scheduled_actions, attributes below
Required:
    - display_name
    - email_address_sender
    - email_addresses
    - email_subject
    - end_date
    - frequency
    - name
    - start_date
    - view_id
Optional:
    - day_of_month
    - days_of_week
    - hour_of_day
    - message
    - weeks_of_month
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    display_name         = string
    email_address_sender = string
    email_addresses      = list(string)
    email_subject        = string
    end_date             = string
    frequency            = string
    name                 = string
    start_date           = string
    view_id              = string
    day_of_month         = optional(number)
    days_of_week         = optional(list(string))
    hour_of_day          = optional(number)
    message              = optional(string)
    weeks_of_month       = optional(list(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cost_management_scheduled_actions : (
        length(trimspace(v.name)) > 0
      )
    ])
    error_message = "must not be empty or only whitespace"
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_management_scheduled_actions : (
        length(v.display_name) >= 1 && length(v.display_name) <= 25
      )
    ])
    error_message = "must be between 1 and 25 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_management_scheduled_actions : (
        length(v.view_id) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_management_scheduled_actions : (
        length(v.email_subject) >= 1 && length(v.email_subject) <= 50
      )
    ])
    error_message = "must be between 1 and 50 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_management_scheduled_actions : (
        alltrue([for x in v.email_addresses : length(x) > 0])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_management_scheduled_actions : (
        v.message == null || (length(v.message) >= 1 && length(v.message) <= 250)
      )
    ])
    error_message = "must be between 1 and 250 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_management_scheduled_actions : (
        length(v.email_address_sender) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_management_scheduled_actions : (
        contains(["Daily", "Monthly", "Weekly"], v.frequency)
      )
    ])
    error_message = "must be one of: \"Daily\", \"Monthly\", \"Weekly\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_management_scheduled_actions : (
        v.days_of_week == null || (alltrue([for x in v.days_of_week : contains(["Friday", "Monday", "Saturday", "Sunday", "Thursday", "Tuesday", "Wednesday"], x)]))
      )
    ])
    error_message = "must be one of: \"Friday\", \"Monday\", \"Saturday\", \"Sunday\", \"Thursday\", \"Tuesday\", \"Wednesday\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_management_scheduled_actions : (
        v.weeks_of_month == null || (alltrue([for x in v.weeks_of_month : contains(["First", "Fourth", "Last", "Second", "Third"], x)]))
      )
    ])
    error_message = "must be one of: \"First\", \"Fourth\", \"Last\", \"Second\", \"Third\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_management_scheduled_actions : (
        v.hour_of_day == null || (v.hour_of_day >= 0 && v.hour_of_day <= 23)
      )
    ])
    error_message = "must be between 0 and 23"
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_management_scheduled_actions : (
        v.day_of_month == null || (v.day_of_month >= 1 && v.day_of_month <= 31)
      )
    ])
    error_message = "must be between 1 and 31"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

