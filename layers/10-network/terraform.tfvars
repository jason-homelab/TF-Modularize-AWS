# 本层特有变量。region/project/environment/tags 见 ../../common.tfvars

vpc_cidr            = "10.0.0.0/16"
availability_zones  = ["ap-east-1a", "ap-east-1b", "ap-east-1c"]
single_nat_gateway  = false
domain_name         = "internal.acme.local"
private_hosted_zone = true
