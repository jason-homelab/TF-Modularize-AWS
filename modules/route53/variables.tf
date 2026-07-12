variable "domain_name" {
  description = "Domain name for the hosted zone, e.g. example.com."
  type        = string
}

variable "comment" {
  description = "Hosted zone comment."
  type        = string
  default     = "Managed by Terraform"
}

variable "private_zone_vpc_ids" {
  description = "VPC IDs to associate for a private hosted zone. Empty => public zone."
  type        = list(string)
  default     = []
}

variable "records" {
  description = <<-EOT
    List of DNS records. Each item:
      name    = FQDN or subdomain
      type    = A | AAAA | CNAME | TXT | ...
      ttl     = number (ignored for alias)
      records = list(string)  (for non-alias)
      alias   = optional object { name, zone_id, evaluate_target_health }
  EOT
  type        = any
  default     = []
}

variable "tags" {
  description = "Tags applied to the hosted zone."
  type        = map(string)
  default     = {}
}
