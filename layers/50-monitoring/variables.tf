variable "region" {
  description = "AWS region."
  type        = string
  default     = "us-east-1"
}

variable "project" {
  description = "Project name."
  type        = string
  default     = "acme"
}

variable "environment" {
  description = "Environment name."
  type        = string
  default     = "prod"
}

variable "alarm_email_endpoints" {
  description = "Email addresses subscribed to the alarm SNS topic."
  type        = list(string)
  default     = []
}

variable "log_retention_in_days" {
  description = "CloudWatch log retention period."
  type        = number
  default     = 30
}

variable "asg_cpu_threshold" {
  description = "ASG average CPU alarm threshold in percent."
  type        = number
  default     = 80
}

variable "rds_freeable_memory_threshold" {
  description = "Aurora freeable memory alarm threshold in bytes."
  type        = number
  default     = 268435456
}

variable "tags" {
  description = "Extra tags."
  type        = map(string)
  default     = {}
}