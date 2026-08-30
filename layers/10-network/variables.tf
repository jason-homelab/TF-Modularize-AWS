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

variable "vpc_cidr" {
  description = "VPC CIDR block."
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "AZs for subnets."
  type        = list(string)
<<<<<<< HEAD
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
=======
  default     = ["ap-east-1a", "ap-east-1b", "ap-east-1c"]
>>>>>>> 29e6ae8 (Clean Terraform artifacts and reset history)
}

variable "single_nat_gateway" {
  description = "Use a single NAT gateway to save cost (non-prod)."
  type        = bool
  default     = false
}

variable "domain_name" {
  description = "Route53 hosted zone domain."
  type        = string
  default     = "internal.acme.local"
}

variable "private_hosted_zone" {
  description = "Create the hosted zone as private (associated to the VPC)."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Extra tags."
  type        = map(string)
  default     = {}
}
