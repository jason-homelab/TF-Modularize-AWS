variable "name" {
  description = "NLB name."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for target groups."
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs to place the NLB in (public for internet-facing)."
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security group IDs for the NLB."
  type        = list(string)
  default     = []
}

variable "internal" {
  description = "Whether the NLB is internal."
  type        = bool
  default     = false
}

variable "cross_zone_enabled" {
  description = "Enable cross-zone load balancing."
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Enable deletion protection."
  type        = bool
  default     = false
}

variable "access_logs_bucket" {
  description = "Optional S3 bucket for access logs."
  type        = string
  default     = null
}

variable "ssl_policy" {
  description = "SSL policy for TLS listeners."
  type        = string
  default     = "ELBSecurityPolicy-TLS13-1-2-2021-06"
}

variable "target_groups" {
  description = <<-EOT
    List of target groups. Each:
      name        = string
      port        = number
      protocol    = TCP | TLS | UDP | TCP_UDP
      target_type = instance | ip | alb   (optional, default instance)
      health_check_protocol / health_check_port (optional)
  EOT
  type        = any
  default     = []
}

variable "listeners" {
  description = <<-EOT
    List of listeners. Each:
      port              = number
      protocol          = TCP | TLS | UDP | TCP_UDP
      target_group_name = string  (matches a target_groups[].name)
      certificate_arn   = string  (optional, required for TLS)
  EOT
  type        = any
  default     = []
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
