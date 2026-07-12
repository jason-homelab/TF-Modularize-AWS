# 跨所有 layer 共享的全局变量。每层都声明了这几个键,故不会产生 undeclared 警告。
# apply 时叠加:terraform apply -var-file=../../common.tfvars -var-file=terraform.tfvars
#
# 注意:state 桶名恒为 "${project}-${environment}-tfstate",各层 remote_state 会自动
# 由 project/environment 推导,无需单独维护 state_bucket。

region      = "us-east-1"
project     = "acme"
environment = "prod"

tags = {
  Owner   = "platform-team"
  CostCtr = "1234"
}
