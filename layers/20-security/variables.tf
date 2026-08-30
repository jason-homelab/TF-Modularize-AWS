variable "region" {
  description = "AWS region."
  type        = string
<<<<<<< HEAD
  default     = "us-east-1"
=======
  default     = "ap-east-1"
>>>>>>> 29e6ae8 (Clean Terraform artifacts and reset history)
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

variable "manage_account_password_policy" {
  description = "Manage the account-wide IAM password policy."
  type        = bool
  default     = true
}

variable "allowed_ingress_cidrs" {
  description = "CIDRs allowed to reach the public load balancer."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "nlb_ingress_ports" {
  description = "Ports exposed on the public load balancer."
  type        = list(number)
  default     = [80, 443]
}

variable "asg_app_port" {
  description = "Application port on ASG instances."
  type        = number
  default     = 8080
}

variable "db_port" {
  description = "Database port."
  type        = number
  default     = 5432
}

variable "cert_common_name" {
  description = "Self-signed certificate common name."
  type        = string
  default     = "internal.acme.local"
}

variable "cert_organization" {
  description = "Self-signed certificate organization."
  type        = string
  default     = "Acme Inc"
}

variable "cert_dns_names" {
  description = "Self-signed certificate SANs."
  type        = list(string)
  default     = ["internal.acme.local", "*.internal.acme.local"]
}

variable "tags" {
  description = "Extra tags."
  type        = map(string)
  default     = {}
}
