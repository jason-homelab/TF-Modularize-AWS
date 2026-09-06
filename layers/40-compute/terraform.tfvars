# 本层特有变量。region/project/environment/tags 见 ../../common.tfvars

kubernetes_version      = "1.33"
eks_node_instance_types = ["t3.large"]
eks_node_desired_size   = 2
eks_node_max_size       = 6

asg_instance_type    = "t3.medium"
asg_app_port         = 8080
asg_desired_capacity = 2
asg_max_size         = 6

alarm_email_endpoints = ["platform-alerts@acme.example"]
