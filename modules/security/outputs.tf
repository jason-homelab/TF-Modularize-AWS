output "nlb_sg_id" {
  description = "Load balancer security group ID."
  value       = aws_security_group.nlb.id
}

output "eks_nodes_sg_id" {
  description = "EKS nodes security group ID."
  value       = aws_security_group.eks_nodes.id
}

output "asg_sg_id" {
  description = "ASG instances security group ID."
  value       = aws_security_group.asg.id
}

output "rds_sg_id" {
  description = "RDS security group ID."
  value       = aws_security_group.rds.id
}
