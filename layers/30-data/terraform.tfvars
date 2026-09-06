# 本层特有变量。region/project/environment/tags 见 ../../common.tfvars

engine_version = "16.4"
database_name  = "appdb"
instance_count = 1
instance_class = "db.t4g.medium"

deletion_protection = false
skip_final_snapshot = true
