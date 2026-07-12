###############################################################################
# Layer 20 - Security: account IAM baseline, security groups, self-signed cert.
###############################################################################

module "iam" {
  source = "../../modules/iam"

  name_prefix                    = local.name_prefix
  manage_account_password_policy = var.manage_account_password_policy
  tags                           = local.common_tags
}

module "security" {
  source = "../../modules/security"

  name_prefix           = local.name_prefix
  vpc_id                = data.terraform_remote_state.network.outputs.vpc_id
  allowed_ingress_cidrs = var.allowed_ingress_cidrs
  nlb_ingress_ports     = var.nlb_ingress_ports
  asg_app_port          = var.asg_app_port
  db_port               = var.db_port
  tags                  = local.common_tags
}

module "self_signed_cert" {
  source = "../../modules/self-signed-cert"

  common_name  = var.cert_common_name
  organization = var.cert_organization
  dns_names    = var.cert_dns_names
  tags         = local.common_tags
}
