# 本层特有变量。region/project/environment/tags 见 ../../common.tfvars

allowed_ingress_cidrs = ["0.0.0.0/0"]
nlb_ingress_ports     = [80, 443]
asg_app_port          = 8080
db_port               = 5432

cert_common_name  = "internal.acme.local"
cert_organization = "Acme Inc"
cert_dns_names    = ["internal.acme.local", "*.internal.acme.local"]
