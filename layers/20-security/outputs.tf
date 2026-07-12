output "eks_cluster_role_arn" {
  value = module.iam.eks_cluster_role_arn
}

output "eks_node_role_arn" {
  value = module.iam.eks_node_role_arn
}

output "rds_monitoring_role_arn" {
  value = module.iam.rds_monitoring_role_arn
}

output "instance_role_arn" {
  value = module.iam.instance_role_arn
}

output "instance_profile_name" {
  value = module.iam.instance_profile_name
}

output "nlb_sg_id" {
  value = module.security.nlb_sg_id
}

output "eks_nodes_sg_id" {
  value = module.security.eks_nodes_sg_id
}

output "asg_sg_id" {
  value = module.security.asg_sg_id
}

output "rds_sg_id" {
  value = module.security.rds_sg_id
}

output "acm_certificate_arn" {
  value = module.self_signed_cert.acm_certificate_arn
}
