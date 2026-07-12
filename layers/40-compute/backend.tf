terraform {
  backend "s3" {
    bucket         = "CHANGE_ME-tfstate"
    key            = "layers/40-compute/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "CHANGE_ME-tflock"
    encrypt        = true
  }
}
