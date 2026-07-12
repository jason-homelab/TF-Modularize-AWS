variable "common_name" {
  description = "Certificate common name (CN), e.g. internal.example.com."
  type        = string
}

variable "organization" {
  description = "Certificate subject organization."
  type        = string
  default     = "Example Org"
}

variable "dns_names" {
  description = "Subject Alternative Names (DNS)."
  type        = list(string)
  default     = []
}

variable "key_algorithm" {
  description = "Private key algorithm: RSA or ECDSA."
  type        = string
  default     = "RSA"
}

variable "rsa_bits" {
  description = "RSA key size (when algorithm is RSA)."
  type        = number
  default     = 2048
}

variable "ecdsa_curve" {
  description = "ECDSA curve (when algorithm is ECDSA)."
  type        = string
  default     = "P256"
}

variable "validity_period_hours" {
  description = "Certificate validity in hours (default ~1 year)."
  type        = number
  default     = 8760
}

variable "early_renewal_hours" {
  description = "Recreate the cert this many hours before expiry."
  type        = number
  default     = 720
}

variable "import_to_acm" {
  description = "Import the certificate into ACM."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to the ACM certificate."
  type        = map(string)
  default     = {}
}
