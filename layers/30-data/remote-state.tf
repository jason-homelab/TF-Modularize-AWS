data "terraform_remote_state" "network" {
  backend = "s3"
  config = {
    bucket = "${var.project}-${var.environment}-tfstate"
    key    = "layers/10-network/terraform.tfstate"
    region = var.region
  }
}

data "terraform_remote_state" "security" {
  backend = "s3"
  config = {
    bucket = "${var.project}-${var.environment}-tfstate"
    key    = "layers/20-security/terraform.tfstate"
    region = var.region
  }
}
