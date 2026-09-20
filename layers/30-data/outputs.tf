output "cluster_endpoint" {
  value = module.rds.cluster_endpoint
}

output "reader_endpoint" {
  value = module.rds.reader_endpoint
}

output "database_name" {
  value = module.rds.database_name
}

output "port" {
  value = module.rds.cluster_port
}

output "master_user_secret_arn" {
  description = "Secrets Manager ARN holding the DB master password."
  value       = module.rds.master_user_secret_arn
}

output "cluster_identifier" {
  description = "RDS cluster identifier for monitoring."
  value       = module.rds.cluster_identifier
}
