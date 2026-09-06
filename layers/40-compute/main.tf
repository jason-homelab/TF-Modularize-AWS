###############################################################################
# Layer 40 - Compute: EKS, generic ASG, public NLB, and CloudWatch alarms.
###############################################################################

locals {
  net = data.terraform_remote_state.network.outputs
  sec = data.terraform_remote_state.security.outputs
}

module "eks" {
  source = "../../modules/eks"

  cluster_name       = "${local.name_prefix}-eks"
  kubernetes_version = var.kubernetes_version
  cluster_role_arn   = local.sec.eks_cluster_role_arn
  node_role_arn      = local.sec.eks_node_role_arn

  private_subnet_ids = local.net.private_subnet_ids
  public_subnet_ids  = local.net.public_subnet_ids

  # Keep the EKS control plane and worker node security groups separate.
  # Reusing the worker SG here often causes VPC/SG mismatches during create.
  cluster_security_group_ids = []

  endpoint_public_access = var.eks_endpoint_public_access
  public_access_cidrs    = var.eks_public_access_cidrs

  node_instance_types = var.eks_node_instance_types
  node_desired_size   = var.eks_node_desired_size
  node_min_size       = var.eks_node_min_size
  node_max_size       = var.eks_node_max_size

  tags = local.common_tags
}

# ---------------------------------------------------------------------------
# Public NLB fronting the ASG app fleet
# ---------------------------------------------------------------------------
module "nlb" {
  source = "../../modules/nlb"

  name               = "${local.name_prefix}-nlb"
  vpc_id             = local.net.vpc_id
  subnet_ids         = local.net.public_subnet_ids
  security_group_ids = [local.sec.nlb_sg_id]
  internal           = false

  target_groups = [{
    name        = "app"
    port        = var.asg_app_port
    protocol    = "TCP"
    target_type = "instance"
  }]

  listeners = [
    {
      port              = 443
      protocol          = "TLS"
      target_group_name = "app"
      certificate_arn   = local.sec.acm_certificate_arn
    },
    {
      port              = 80
      protocol          = "TCP"
      target_group_name = "app"
    }
  ]

  tags = local.common_tags
}

# ---------------------------------------------------------------------------
# Generic ASG app fleet attached to the NLB
# ---------------------------------------------------------------------------
module "asg" {
  source = "../../modules/asg"

  name_prefix           = "${local.name_prefix}-app"
  subnet_ids            = local.net.private_subnet_ids
  security_group_ids    = [local.sec.asg_sg_id]
  instance_profile_name = local.sec.instance_profile_name

  instance_type    = var.asg_instance_type
  desired_capacity = var.asg_desired_capacity
  min_size         = var.asg_min_size
  max_size         = var.asg_max_size

  health_check_type = "ELB"
  target_group_arns = [module.nlb.target_group_arns["app"]]

  tags = local.common_tags
}

# ---------------------------------------------------------------------------
# CloudWatch: log groups + alarms wired to SNS
# ---------------------------------------------------------------------------
module "cloudwatch" {
  source = "../../modules/cloudwatch"

  name_prefix           = local.name_prefix
  alarm_email_endpoints = var.alarm_email_endpoints

  log_groups = [
    { name = "/aws/eks/${local.name_prefix}-eks/application", retention_in_days = 30 },
    { name = "/${local.name_prefix}/app", retention_in_days = 30 },
  ]

  metric_alarms = [
    {
      name                = "asg-high-cpu"
      namespace           = "AWS/EC2"
      metric_name         = "CPUUtilization"
      threshold           = 80
      comparison_operator = "GreaterThanThreshold"
      dimensions          = { AutoScalingGroupName = module.asg.asg_name }
      description         = "ASG average CPU above 80%"
    },
    {
      name                = "nlb-unhealthy-hosts"
      namespace           = "AWS/NetworkELB"
      metric_name         = "UnHealthyHostCount"
      threshold           = 0
      comparison_operator = "GreaterThanThreshold"
      statistic           = "Maximum"
      dimensions          = { LoadBalancer = module.nlb.nlb_arn }
      description         = "NLB has unhealthy targets"
    },
  ]

  tags = local.common_tags
}
