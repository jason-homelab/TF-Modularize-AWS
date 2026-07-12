variable "name_prefix" {
  description = "Prefix for CloudWatch resource names."
  type        = string
}

variable "log_groups" {
  description = <<-EOT
    List of log groups. Each:
      name              = string
      retention_in_days = number (optional)
  EOT
  type        = any
  default     = []
}

variable "default_retention_in_days" {
  description = "Default log retention when a group omits it."
  type        = number
  default     = 30
}

variable "kms_key_arn" {
  description = "Optional KMS key ARN for log group encryption."
  type        = string
  default     = null
}

variable "create_alarm_topic" {
  description = "Create an SNS topic for alarm notifications."
  type        = bool
  default     = true
}

variable "alarm_email_endpoints" {
  description = "Email addresses to subscribe to the alarm topic."
  type        = list(string)
  default     = []
}

variable "alarm_actions" {
  description = "External alarm action ARNs (used when create_alarm_topic is false)."
  type        = list(string)
  default     = []
}

variable "metric_alarms" {
  description = <<-EOT
    List of metric alarms. Each:
      name                = string
      namespace           = string
      metric_name         = string
      threshold           = number
      comparison_operator = string
      statistic / period / evaluation_periods / dimensions / description (optional)
  EOT
  type        = any
  default     = []
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
