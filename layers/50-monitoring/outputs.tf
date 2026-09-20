output "alarm_topic_arn" {
  description = "SNS topic ARN used by CloudWatch alarms."
  value       = module.cloudwatch.alarm_topic_arn
}

output "alarm_names" {
  description = "CloudWatch alarm names."
  value       = module.cloudwatch.alarm_names
}

output "log_group_names" {
  description = "Managed CloudWatch log groups."
  value       = module.cloudwatch.log_group_names
}