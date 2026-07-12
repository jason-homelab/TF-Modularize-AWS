terraform {
  backend "s3" {
    bucket         = "CHANGE_ME-tfstate"
    key            = "layers/30-data/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "CHANGE_ME-tflock"
    encrypt        = true
  }
}
