output "eks_cluster_role_arn" {
  description = "IAM role ARN for the EKS control plane."
  value       = aws_iam_role.eks_cluster.arn
}

output "eks_node_role_arn" {
  description = "IAM role ARN for EKS worker nodes."
  value       = aws_iam_role.eks_node.arn
}

output "rds_monitoring_role_arn" {
  description = "IAM role ARN for RDS enhanced monitoring."
  value       = aws_iam_role.rds_monitoring.arn
}

output "instance_role_arn" {
  description = "IAM role ARN for generic EC2/ASG instances."
  value       = aws_iam_role.instance.arn
}

output "instance_profile_name" {
  description = "Instance profile name for generic EC2/ASG instances."
  value       = aws_iam_instance_profile.instance.name
}

output "instance_profile_arn" {
  description = "Instance profile ARN for generic EC2/ASG instances."
  value       = aws_iam_instance_profile.instance.arn
}
