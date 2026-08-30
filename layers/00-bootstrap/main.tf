###############################################################################
# Layer 00 - Bootstrap
# Creates the S3 state bucket + DynamoDB lock table.
#
# Starts with LOCAL state (see the commented backend below). After the first
# apply, uncomment the backend block, run `terraform init -migrate-state`, and
# every other layer will use this bucket.
###############################################################################

terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.60"
    }
  }

<<<<<<< HEAD
  # Step 2 (after first apply): uncomment and run `terraform init -migrate-state`
  # backend "s3" {
  #   bucket         = "CHANGE_ME-tfstate"
  #   key            = "layers/00-bootstrap/terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "CHANGE_ME-tflock"
  #   encrypt        = true
  # }
=======
#  Step 2 (after first apply): uncomment and run `terraform init -migrate-state`
  backend "s3" {
    bucket       = "acme-devops-ops-prod-tfstate"
    key          = "layers/00-bootstrap/terraform.tfstate"
    region       = "ap-east-1"
    encrypt      = true
    use_lockfile = true
  }
>>>>>>> 29e6ae8 (Clean Terraform artifacts and reset history)
}

provider "aws" {
  region = var.region
  default_tags {
    tags = local.common_tags
  }
}

locals {
  name_prefix = "${var.project}-${var.environment}"
  common_tags = merge(var.tags, {
    Project     = var.project
    Environment = var.environment
    ManagedBy   = "terraform"
    Layer       = "00-bootstrap"
  })
}

module "s3_backend" {
  source = "../../modules/s3-backend"

  state_bucket_name = "${local.name_prefix}-tfstate"
  lock_table_name   = "${local.name_prefix}-tflock"
  tags              = local.common_tags
}
