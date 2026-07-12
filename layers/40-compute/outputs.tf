output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "eks_oidc_provider_arn" {
  value = module.eks.oidc_provider_arn
}

output "nlb_dns_name" {
  value = module.nlb.nlb_dns_name
}

output "nlb_zone_id" {
  value = module.nlb.nlb_zone_id
}

output "asg_name" {
  value = module.asg.asg_name
}

output "alarm_topic_arn" {
  value = module.cloudwatch.alarm_topic_arn
}
