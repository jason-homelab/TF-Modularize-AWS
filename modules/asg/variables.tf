variable "name_prefix" {
  description = "Name prefix for launch template and ASG."
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs the ASG launches instances into (usually private)."
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security group IDs for instances."
  type        = list(string)
}

variable "instance_profile_name" {
  description = "IAM instance profile name."
  type        = string
}

variable "ami_id" {
  description = "AMI ID. Null resolves latest Amazon Linux 2023 from SSM."
  type        = string
  default     = null
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.medium"
}

variable "user_data_base64" {
  description = "Base64-encoded user data."
  type        = string
  default     = null
}

variable "root_volume_size" {
  description = "Root EBS volume size in GiB."
  type        = number
  default     = 30
}

variable "desired_capacity" {
  description = "Desired instance count."
  type        = number
  default     = 2
}

variable "min_size" {
  description = "Minimum instance count."
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Maximum instance count."
  type        = number
  default     = 6
}

variable "health_check_type" {
  description = "EC2 or ELB."
  type        = string
  default     = "EC2"
}

variable "health_check_grace_period" {
  description = "Grace period in seconds before health checks start."
  type        = number
  default     = 300
}

variable "target_group_arns" {
  description = "Target group ARNs to attach instances to."
  type        = list(string)
  default     = []
}

variable "target_cpu_utilization" {
  description = "Target average CPU % for the scaling policy."
  type        = number
  default     = 60
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
