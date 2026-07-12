output "log_group_names" {
  description = "Created log group names."
  value       = [for lg in aws_cloudwatch_log_group.this : lg.name]
}

output "alarm_topic_arn" {
  description = "SNS alarm topic ARN (null if not created)."
  value       = var.create_alarm_topic ? aws_sns_topic.alarms[0].arn : null
}

output "alarm_names" {
  description = "Created metric alarm names."
  value       = [for a in aws_cloudwatch_metric_alarm.this : a.alarm_name]
}
