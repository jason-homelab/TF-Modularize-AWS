variable "region" {
  description = "AWS region."
  type        = string
  default     = "ap-east-1"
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

variable "engine_version" {
  description = "Aurora PostgreSQL engine version."
  type        = string
  default     = "16.4"
}

variable "parameter_group_family" {
  description = "Cluster parameter group family."
  type        = string
  default     = "aurora-postgresql16"
}

variable "database_name" {
  description = "Initial database name."
  type        = string
  default     = "appdb"
}

variable "master_username" {
  description = "Master username."
  type        = string
  default     = "dbadmin"
}

variable "db_port" {
  description = "Database port."
  type        = number
  default     = 5432
}

variable "instance_count" {
  description = "Number of cluster instances."
  type        = number
  default     = 1
}

variable "instance_class" {
  description = "Instance class."
  type        = string
  default     = "db.t4g.medium"
}

variable "deletion_protection" {
  description = "Enable deletion protection."
  type        = bool
  default     = false
}

variable "skip_final_snapshot" {
  description = "Skip final snapshot on destroy (non-prod only)."
  type        = bool
  default     = true
}

variable "backup_retention_period" {
  description = "Backup retention in days."
  type        = number
  default     = 1
}

variable "monitoring_interval" {
  description = "Enhanced monitoring interval in seconds (0 disables)."
  type        = number
  default     = 0
}

variable "tags" {
  description = "Extra tags."
  type        = map(string)
  default     = {}
}
