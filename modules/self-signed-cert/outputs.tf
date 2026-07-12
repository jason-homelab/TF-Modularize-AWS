output "cert_pem" {
  description = "PEM-encoded self-signed certificate."
  value       = tls_self_signed_cert.this.cert_pem
}

output "private_key_pem" {
  description = "PEM-encoded private key."
  value       = tls_private_key.this.private_key_pem
  sensitive   = true
}

output "acm_certificate_arn" {
  description = "ACM certificate ARN (null if not imported)."
  value       = var.import_to_acm ? aws_acm_certificate.this[0].arn : null
}
