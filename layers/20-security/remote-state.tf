###############################################################################
# Reference outputs from lower layers.
###############################################################################

data "terraform_remote_state" "network" {
  backend = "s3"
  config = {
    bucket = "${var.project}-${var.environment}-tfstate"
    key    = "layers/10-network/terraform.tfstate"
    region = var.region
  }
}
