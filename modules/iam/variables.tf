variable "name_prefix" {
  description = "Prefix for IAM resource names, e.g. \"myapp-prod\"."
  type        = string
}

variable "manage_account_password_policy" {
  description = "Whether to manage the account-wide IAM password policy."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
