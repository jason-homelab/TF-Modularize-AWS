###############################################################################
# Remote state backend. Replace CHANGE_ME with the bucket/table created by
# layer 00-bootstrap, then run `terraform init`.
###############################################################################

terraform {
  backend "s3" {
<<<<<<< HEAD
    bucket         = "CHANGE_ME-tfstate"
    key            = "layers/10-network/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "CHANGE_ME-tflock"
    encrypt        = true
=======
    bucket       = "acme-devops-ops-prod-tfstate"
    key          = "layers/10-network/terraform.tfstate"
    region       = "ap-east-1"
    encrypt      = true
    use_lockfile = true
>>>>>>> 29e6ae8 (Clean Terraform artifacts and reset history)
  }
}
