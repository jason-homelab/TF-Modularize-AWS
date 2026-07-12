###############################################################################
# Remote state backend. Replace CHANGE_ME with the bucket/table created by
# layer 00-bootstrap, then run `terraform init`.
###############################################################################

terraform {
  backend "s3" {
    bucket         = "CHANGE_ME-tfstate"
    key            = "layers/10-network/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "CHANGE_ME-tflock"
    encrypt        = true
  }
}
