###############################################################################
# Layer 50 - Monitoring: centralized logs, notifications, and service alarms.
###############################################################################

locals {
  data    = data.terraform_remote_state.data.outputs
  compute = data.terraform_remote_state.compute.outputs

  # CloudWatch NetworkELB dimensions use net/<name>/<id>, not the full ARN.
  nlb_dimension = split(":", local.compute.nlb_arn)[5]
}

module "cloudwatch" {
  source = "../../modules/cloudwatch"

  name_prefix           = local.name_prefix
  alarm_email_endpoints = var.alarm_email_endpoints

  log_groups = [
    {
      name              = "/aws/eks/${local.compute.eks_cluster_name}/application"
      retention_in_days = var.log_retention_in_days
    },
    {
      name              = "/${local.name_prefix}/app"
      retention_in_days = var.log_retention_in_days
    },
  ]

  metric_alarms = [
    {
      name                = "eks-cluster-failed"
      namespace           = "AWS/EKS"
      metric_name         = "cluster_failed"
      threshold           = 0
      comparison_operator = "GreaterThanThreshold"
      statistic           = "Maximum"
      period              = 60
      evaluation_periods  = 1
      dimensions          = { ClusterName = local.compute.eks_cluster_name }
      description         = "EKS cluster reports a failed state"
    },
    {
      name                = "asg-high-cpu"
      namespace           = "AWS/EC2"
      metric_name         = "CPUUtilization"
      threshold           = var.asg_cpu_threshold
      comparison_operator = "GreaterThanThreshold"
      dimensions          = { AutoScalingGroupName = local.compute.asg_name }
      description         = "ASG average CPU is above the configured threshold"
    },
    {
      name                = "nlb-unhealthy-hosts"
      namespace           = "AWS/NetworkELB"
      metric_name         = "UnHealthyHostCount"
      threshold           = 0
      comparison_operator = "GreaterThanThreshold"
      statistic           = "Maximum"
      dimensions          = { LoadBalancer = local.nlb_dimension }
      description         = "NLB has unhealthy targets"
    },
    {
      name                = "aurora-high-cpu"
      namespace           = "AWS/RDS"
      metric_name         = "CPUUtilization"
      threshold           = 80
      comparison_operator = "GreaterThanThreshold"
      dimensions          = { DBClusterIdentifier = local.data.cluster_identifier }
      description         = "Aurora cluster CPU is above 80%"
    },
    {
      name                = "aurora-low-freeable-memory"
      namespace           = "AWS/RDS"
      metric_name         = "FreeableMemory"
      threshold           = var.rds_freeable_memory_threshold
      comparison_operator = "LessThanThreshold"
      dimensions          = { DBClusterIdentifier = local.data.cluster_identifier }
      description         = "Aurora cluster freeable memory is low"
    },
  ]

  tags = local.common_tags
}