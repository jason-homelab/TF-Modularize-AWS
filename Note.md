lock_table = "acme-devops-ops-prod-tflock"
state_bucket = "acme-devops-ops-prod-tfstate"


grep -rl CHANGE_ME layers | xargs sed -i '' -e 's/CHANGE_ME-tfstate/acme-devops-ops-prod-tfstate/g' -e 's/CHANGE_ME-tflock/acme-devops-ops-prod-tflock/g'

# Sensitive token removed from repository history and working tree.