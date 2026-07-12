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

# --- EKS ---
variable "kubernetes_version" {
  description = "Kubernetes version."
  type        = string
  default     = "1.30"
}

variable "eks_endpoint_public_access" {
  description = "Expose the EKS API server publicly."
  type        = bool
  default     = true
}

variable "eks_public_access_cidrs" {
  description = "CIDRs allowed to reach the public EKS API endpoint."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "eks_node_instance_types" {
  description = "EKS node group instance types."
  type        = list(string)
  default     = ["t3.large"]
}

variable "eks_node_desired_size" {
  description = "EKS desired node count."
  type        = number
  default     = 2
}

variable "eks_node_min_size" {
  description = "EKS minimum node count."
  type        = number
  default     = 2
}

variable "eks_node_max_size" {
  description = "EKS maximum node count."
  type        = number
  default     = 6
}

# --- ASG ---
variable "asg_instance_type" {
  description = "ASG instance type."
  type        = string
  default     = "t3.medium"
}

variable "asg_app_port" {
  description = "Application port exposed by ASG instances."
  type        = number
  default     = 8080
}

variable "asg_desired_capacity" {
  description = "ASG desired capacity."
  type        = number
  default     = 2
}

variable "asg_min_size" {
  description = "ASG minimum size."
  type        = number
  default     = 2
}

variable "asg_max_size" {
  description = "ASG maximum size."
  type        = number
  default     = 6
}

# --- CloudWatch ---
variable "alarm_email_endpoints" {
  description = "Emails subscribed to the CloudWatch alarm SNS topic."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Extra tags."
  type        = map(string)
  default     = {}
}
