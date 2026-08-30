terraform {
  backend "s3" {
<<<<<<< HEAD
    bucket         = "CHANGE_ME-tfstate"
    key            = "layers/20-security/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "CHANGE_ME-tflock"
    encrypt        = true
=======
    bucket       = "acme-devops-ops-prod-tfstate"
    key          = "layers/20-security/terraform.tfstate"
    region       = "ap-east-1"
    encrypt      = true
    use_lockfile = true
>>>>>>> 29e6ae8 (Clean Terraform artifacts and reset history)
  }
}
