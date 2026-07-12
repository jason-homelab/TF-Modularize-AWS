output "nlb_arn" {
  description = "NLB ARN."
  value       = aws_lb.this.arn
}

output "nlb_dns_name" {
  description = "NLB DNS name."
  value       = aws_lb.this.dns_name
}

output "nlb_zone_id" {
  description = "NLB hosted zone ID (for Route53 alias records)."
  value       = aws_lb.this.zone_id
}

output "target_group_arns" {
  description = "Map of target group name => ARN."
  value       = { for k, tg in aws_lb_target_group.this : k => tg.arn }
}
