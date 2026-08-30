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
  description = "Project name, used as a resource name prefix."
  type        = string
  default     = "acme"
}

variable "environment" {
  description = "Environment name (e.g. dev, staging, prod)."
  type        = string
  default     = "prod"
}

variable "tags" {
  description = "Extra tags applied to all resources."
  type        = map(string)
  default     = {}
}
