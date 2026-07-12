###############################################################################
# Layer 10 - Network: VPC (+ subnets/NAT/endpoints) and Route53 hosted zone.
###############################################################################

module "vpc" {
  source = "../../modules/vpc"

  name               = local.name_prefix
  cidr_block         = var.vpc_cidr
  availability_zones = var.availability_zones
  single_nat_gateway = var.single_nat_gateway

  # Tags required for EKS load balancer subnet auto-discovery.
  public_subnet_tags = {
    "kubernetes.io/role/elb"                         = "1"
    "kubernetes.io/cluster/${local.name_prefix}-eks" = "shared"
  }
  private_subnet_tags = {
    "kubernetes.io/role/internal-elb"                = "1"
    "kubernetes.io/cluster/${local.name_prefix}-eks" = "shared"
  }

  tags = local.common_tags
}

module "route53" {
  source = "../../modules/route53"

  domain_name          = var.domain_name
  private_zone_vpc_ids = var.private_hosted_zone ? [module.vpc.vpc_id] : []
  tags                 = local.common_tags
}
