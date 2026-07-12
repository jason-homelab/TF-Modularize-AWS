###############################################################################
# Layer 30 - Data: Aurora PostgreSQL cluster.
###############################################################################

module "rds" {
  source = "../../modules/rds"

  name_prefix        = local.name_prefix
  subnet_ids         = data.terraform_remote_state.network.outputs.private_subnet_ids
  security_group_ids = [data.terraform_remote_state.security.outputs.rds_sg_id]

  engine_version         = var.engine_version
  parameter_group_family = var.parameter_group_family
  database_name          = var.database_name
  master_username        = var.master_username
  port                   = var.db_port

  instance_count = var.instance_count
  instance_class = var.instance_class

  deletion_protection     = var.deletion_protection
  skip_final_snapshot     = var.skip_final_snapshot
  backup_retention_period = var.backup_retention_period

  monitoring_interval = var.monitoring_interval
  monitoring_role_arn = data.terraform_remote_state.security.outputs.rds_monitoring_role_arn

  tags = local.common_tags
}
