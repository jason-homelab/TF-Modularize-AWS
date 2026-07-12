###############################################################################
# Security groups for the platform tiers: NLB, EKS, ASG app nodes, and RDS.
###############################################################################

# ---------------------------------------------------------------------------
# Public NLB / load balancer SG
# ---------------------------------------------------------------------------
resource "aws_security_group" "nlb" {
  name        = "${var.name_prefix}-nlb"
  description = "Ingress to the public load balancer."
  vpc_id      = var.vpc_id
  tags        = merge(var.tags, { Name = "${var.name_prefix}-nlb" })
}

resource "aws_security_group_rule" "nlb_ingress" {
  for_each          = toset([for p in var.nlb_ingress_ports : tostring(p)])
  type              = "ingress"
  security_group_id = aws_security_group.nlb.id
  from_port         = tonumber(each.value)
  to_port           = tonumber(each.value)
  protocol          = "tcp"
  cidr_blocks       = var.allowed_ingress_cidrs
  description       = "Public ingress on ${each.value}"
}

resource "aws_security_group_rule" "nlb_egress" {
  type              = "egress"
  security_group_id = aws_security_group.nlb.id
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  description       = "Allow all egress"
}

# ---------------------------------------------------------------------------
# EKS worker / app SG
# ---------------------------------------------------------------------------
resource "aws_security_group" "eks_nodes" {
  name        = "${var.name_prefix}-eks-nodes"
  description = "EKS worker nodes."
  vpc_id      = var.vpc_id
  tags        = merge(var.tags, { Name = "${var.name_prefix}-eks-nodes" })
}

resource "aws_security_group_rule" "eks_nodes_self" {
  type              = "ingress"
  security_group_id = aws_security_group.eks_nodes.id
  self              = true
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  description       = "Node-to-node traffic"
}

resource "aws_security_group_rule" "eks_nodes_from_nlb" {
  type                     = "ingress"
  security_group_id        = aws_security_group.eks_nodes.id
  source_security_group_id = aws_security_group.nlb.id
  from_port                = 0
  to_port                  = 65535
  protocol                 = "tcp"
  description              = "Traffic from load balancer"
}

resource "aws_security_group_rule" "eks_nodes_egress" {
  type              = "egress"
  security_group_id = aws_security_group.eks_nodes.id
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  description       = "Allow all egress"
}

# ---------------------------------------------------------------------------
# Generic ASG app SG
# ---------------------------------------------------------------------------
resource "aws_security_group" "asg" {
  name        = "${var.name_prefix}-asg"
  description = "Generic ASG application instances."
  vpc_id      = var.vpc_id
  tags        = merge(var.tags, { Name = "${var.name_prefix}-asg" })
}

resource "aws_security_group_rule" "asg_from_nlb" {
  type                     = "ingress"
  security_group_id        = aws_security_group.asg.id
  source_security_group_id = aws_security_group.nlb.id
  from_port                = var.asg_app_port
  to_port                  = var.asg_app_port
  protocol                 = "tcp"
  description              = "App traffic from load balancer"
}

resource "aws_security_group_rule" "asg_egress" {
  type              = "egress"
  security_group_id = aws_security_group.asg.id
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  description       = "Allow all egress"
}

# ---------------------------------------------------------------------------
# RDS SG: only reachable from EKS nodes + ASG instances
# ---------------------------------------------------------------------------
resource "aws_security_group" "rds" {
  name        = "${var.name_prefix}-rds"
  description = "PostgreSQL access from application tiers only."
  vpc_id      = var.vpc_id
  tags        = merge(var.tags, { Name = "${var.name_prefix}-rds" })
}

resource "aws_security_group_rule" "rds_from_eks" {
  type                     = "ingress"
  security_group_id        = aws_security_group.rds.id
  source_security_group_id = aws_security_group.eks_nodes.id
  from_port                = var.db_port
  to_port                  = var.db_port
  protocol                 = "tcp"
  description              = "PostgreSQL from EKS nodes"
}

resource "aws_security_group_rule" "rds_from_asg" {
  type                     = "ingress"
  security_group_id        = aws_security_group.rds.id
  source_security_group_id = aws_security_group.asg.id
  from_port                = var.db_port
  to_port                  = var.db_port
  protocol                 = "tcp"
  description              = "PostgreSQL from ASG instances"
}
