###############################################################################
# CloudWatch: log groups, SNS alarm topic, and metric alarms.
###############################################################################

resource "aws_cloudwatch_log_group" "this" {
  for_each          = { for lg in var.log_groups : lg.name => lg }
  name              = each.value.name
  retention_in_days = try(each.value.retention_in_days, var.default_retention_in_days)
  kms_key_id        = var.kms_key_arn
  tags              = merge(var.tags, { Name = each.value.name })
}

# ---------------------------------------------------------------------------
# SNS topic for alarm notifications
# ---------------------------------------------------------------------------
resource "aws_sns_topic" "alarms" {
  count = var.create_alarm_topic ? 1 : 0
  name  = "${var.name_prefix}-alarms"
  tags  = var.tags
}

resource "aws_sns_topic_subscription" "email" {
  for_each  = var.create_alarm_topic ? toset(var.alarm_email_endpoints) : []
  topic_arn = aws_sns_topic.alarms[0].arn
  protocol  = "email"
  endpoint  = each.value
}

locals {
  alarm_actions = var.create_alarm_topic ? [aws_sns_topic.alarms[0].arn] : var.alarm_actions
}

# ---------------------------------------------------------------------------
# Metric alarms
# ---------------------------------------------------------------------------
resource "aws_cloudwatch_metric_alarm" "this" {
  for_each = { for a in var.metric_alarms : a.name => a }

  alarm_name          = "${var.name_prefix}-${each.value.name}"
  namespace           = each.value.namespace
  metric_name         = each.value.metric_name
  statistic           = try(each.value.statistic, "Average")
  period              = try(each.value.period, 300)
  evaluation_periods  = try(each.value.evaluation_periods, 2)
  threshold           = each.value.threshold
  comparison_operator = each.value.comparison_operator
  dimensions          = try(each.value.dimensions, {})
  treat_missing_data  = try(each.value.treat_missing_data, "missing")

  alarm_actions = local.alarm_actions
  ok_actions    = local.alarm_actions

  alarm_description = try(each.value.description, "Managed by Terraform")
  tags              = var.tags
}
