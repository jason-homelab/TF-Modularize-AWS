data "terraform_remote_state" "data" {
  backend = "s3"

  config = {
    bucket = "${var.project}-${var.environment}-tfstate"
    key    = "layers/30-data/terraform.tfstate"
    region = var.region
  }
}

data "terraform_remote_state" "compute" {
  backend = "s3"

  config = {
    bucket = "${var.project}-${var.environment}-tfstate"
    key    = "layers/40-compute/terraform.tfstate"
    region = var.region
  }
}