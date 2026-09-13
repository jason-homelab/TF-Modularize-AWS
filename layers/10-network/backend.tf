###############################################################################
# Remote state backend. Replace CHANGE_ME with the bucket/table created by
# layer 00-bootstrap, then run `terraform init`.
###############################################################################

terraform {
  backend "s3" {
    bucket       = "acme-devops-ops-prod-tfstate"
    key          = "layers/10-network/terraform.tfstate"
    region       = "ap-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
