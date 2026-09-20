# terraform-aws-bootstrap

分层 + 模块化的 Terraform 代码,用于从零初始化一个 AWS 账号。

## 设计

- **modules/** —— 可复用、无状态的资源模块,不含 provider/backend 配置。
- **layers/** —— 按依赖顺序编排的分层,每层拥有独立的 state 文件,高层通过
  `terraform_remote_state` 读取低层输出。

```
common.tfvars    全局共享变量(region/project/environment/tags),各层 apply 时 -var-file 叠加

layers/
  00-bootstrap   S3 state 桶 + DynamoDB 锁表   (先本地 state,后迁移到 S3)
  10-network     VPC / 子网 / NAT / VPC Endpoint / Route53 Hosted Zone
  20-security    IAM baseline+角色 / Security Group / 自签名证书(导入 ACM)
  30-data        Aurora PostgreSQL 集群
  40-compute     EKS / ASG / NLB
  50-monitoring  CloudWatch logs / SNS / service alarms

modules/
  s3-backend  iam  vpc  security  route53  self-signed-cert
  rds  eks  asg  nlb  cloudwatch
```

## 资源清单

| 需求 | 实现 |
|------|------|
| S3 Terraform backend | `modules/s3-backend`(版本控制 + 加密 + TLS-only + DynamoDB 锁) |
| VPC | `modules/vpc`(多 AZ 公私子网、NAT、S3 Gateway Endpoint) |
| Security | `modules/security`(NLB/EKS/ASG/RDS 安全组) + `modules/iam` |
| IAM | `modules/iam`(密码策略、EKS/节点/RDS 监控/实例角色、instance profile) |
| EKS | `modules/eks`(集群 + 托管节点组 + IRSA OIDC + add-ons) |
| RDS (pgsql cluster) | `modules/rds`(Aurora PostgreSQL,写/读实例,Secrets Manager 托管口令) |
| CloudWatch | `modules/cloudwatch`(Log Group、Metric Alarm、SNS 告警)，由 `50-monitoring` 统一编排 |
| ASG 自动伸缩 | `modules/asg`(Launch Template + ASG + CPU 目标追踪伸缩) |
| NLB | `modules/nlb`(Network Load Balancer + Target Group + Listener) |
| Route53 | `modules/route53`(Hosted Zone + 记录) |
| 自签名证书 | `modules/self-signed-cert`(tls 自签 + 导入 ACM) |

## 部署顺序

前置:已配置 AWS 凭证(`aws sts get-caller-identity` 可通过),Terraform ≥ 1.5。

**tfvars 分两层**:仓库根的 `common.tfvars` 放全局共享变量(region/project/environment/tags),
各层的 `terraform.tfvars` 只放本层特有变量。apply 时用两个 `-var-file` 叠加(后者覆盖前者)。
先按需编辑 `common.tfvars`。

> state 桶名恒为 `${project}-${environment}-tfstate`,各层 remote state 会自动推导,无需单独配置。

### 1. Bootstrap(创建远端 state 存储)

```bash
cd layers/00-bootstrap
terraform init
terraform apply -var-file=../../common.tfvars
```

记下输出的 `state_bucket` 与 `lock_table`(形如 `acme-prod-tfstate` / `acme-prod-tflock`)。

**将本层 state 迁移到 S3(可选但推荐):** 打开 `layers/00-bootstrap/main.tf`,
取消 `backend "s3"` 注释并填入上面的桶名/表名,然后:

```bash
terraform init -migrate-state
```

### 2. 配置各高层的 backend

layers 10~50 的 `backend.tf` 里把 `CHANGE_ME-tfstate` / `CHANGE_ME-tflock`
替换成第 1 步的真实值(region 也一并核对)。可用一条命令批量替换:

```bash
cd ../..                     # 回到仓库根目录
grep -rl CHANGE_ME layers | xargs sed -i '' \
  -e 's/CHANGE_ME-tfstate/acme-prod-tfstate/g' \
  -e 's/CHANGE_ME-tflock/acme-prod-tflock/g'   # macOS 语法;Linux 去掉 sed 后的 ''
```

### 3. 按顺序 apply 其余各层

```bash
for layer in 10-network 20-security 30-data 40-compute 50-monitoring; do
  cd layers/$layer
  cp terraform.tfvars.example terraform.tfvars   # 首次:填本层特有变量
  terraform init
  terraform apply -var-file=../../common.tfvars -var-file=terraform.tfvars
  cd ../..
done
```

> 两个 `-var-file` 叠加:`common.tfvars` 提供 region/project/environment/tags,
> `terraform.tfvars` 提供本层特有变量。跨目录的共享文件必须显式 `-var-file`,
> 不会被 `*.auto.tfvars` 自动加载。

> 已有环境注意:CloudWatch 资源原先属于 `40-compute` state,现在由
> `50-monitoring` 接管。不要直接对已有环境执行上述循环;先备份两个 state,
> 将原 `module.cloudwatch` 资源迁移到 `50-monitoring` state(或按资源导入),
> 再 apply `50-monitoring`,避免重复创建或删除现有告警。

## 销毁

逆序销毁:`50-monitoring → 40-compute → 30-data → 20-security → 10-network → 00-bootstrap`。
注意 RDS 默认开启 `deletion_protection` 且保留最终快照;非生产可在 tfvars 中设
`deletion_protection = false`、`skip_final_snapshot = true`。

## 说明与后续加固

- **自签名证书** 仅供内部/测试;生产对外服务请改用 ACM 公有证书或 DNS 校验。
- **EKS / RDS 公网访问**:示例默认 `0.0.0.0/0`,生产请收窄到办公网/跳板机 CIDR。
- **RDS 主口令** 由 RDS 通过 Secrets Manager 托管(`manage_master_user_password`),
  不落 state 明文;应用侧读取 `master_user_secret_arn`。
- **Kubernetes/Helm provider**:若要用 Terraform 部署集群内工作负载,可在 40-compute
  追加 `kubernetes`/`helm` provider,认证信息取自 `module.eks` 输出。
