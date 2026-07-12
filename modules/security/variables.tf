variable "name_prefix" {
  description = "Prefix for security group names."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID to create security groups in."
  type        = string
}

variable "allowed_ingress_cidrs" {
  description = "CIDRs allowed to reach the public load balancer."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "nlb_ingress_ports" {
  description = "TCP ports exposed on the public load balancer."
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

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
