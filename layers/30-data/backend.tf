terraform {
  backend "s3" {
    bucket       = "acme-devops-ops-prod-tfstate"
    key          = "layers/30-data/terraform.tfstate"
    region       = "ap-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
