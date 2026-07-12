###############################################################################
# Self-signed TLS certificate, optionally imported into ACM for use by ELBs.
###############################################################################

resource "tls_private_key" "this" {
  algorithm   = var.key_algorithm
  rsa_bits    = var.rsa_bits
  ecdsa_curve = var.ecdsa_curve
}

resource "tls_self_signed_cert" "this" {
  private_key_pem = tls_private_key.this.private_key_pem

  subject {
    common_name  = var.common_name
    organization = var.organization
  }

  dns_names             = var.dns_names
  validity_period_hours = var.validity_period_hours
  early_renewal_hours   = var.early_renewal_hours

  allowed_uses = [
    "key_encipherment",
    "digital_signature",
    "server_auth",
  ]
}

# Import into ACM so it can be referenced by NLB/ALB/CloudFront, etc.
resource "aws_acm_certificate" "this" {
  count             = var.import_to_acm ? 1 : 0
  private_key       = tls_private_key.this.private_key_pem
  certificate_body  = tls_self_signed_cert.this.cert_pem
  certificate_chain = null

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(var.tags, { Name = var.common_name })
}
