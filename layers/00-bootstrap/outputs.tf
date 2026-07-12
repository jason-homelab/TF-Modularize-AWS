output "state_bucket" {
  description = "Terraform state bucket name (use in other layers' backend config)."
  value       = module.s3_backend.state_bucket_id
}

output "lock_table" {
  description = "DynamoDB lock table name."
  value       = module.s3_backend.lock_table_name
}
