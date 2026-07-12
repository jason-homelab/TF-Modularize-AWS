variable "name" {
  description = "VPC name / prefix."
  type        = string
}

variable "cidr_block" {
  description = "VPC CIDR block (recommended /16)."
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "List of AZs to spread subnets across."
  type        = list(string)
}

variable "single_nat_gateway" {
  description = "Use a single NAT gateway (cheaper) instead of one per AZ."
  type        = bool
  default     = false
}

variable "enable_s3_endpoint" {
  description = "Create an S3 gateway VPC endpoint."
  type        = bool
  default     = true
}

variable "public_subnet_tags" {
  description = "Extra tags for public subnets (e.g. ELB discovery tags)."
  type        = map(string)
  default     = {}
}

variable "private_subnet_tags" {
  description = "Extra tags for private subnets (e.g. internal-ELB discovery tags)."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
