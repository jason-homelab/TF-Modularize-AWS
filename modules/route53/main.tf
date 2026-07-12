###############################################################################
# Route53 hosted zone (public or private) + arbitrary records.
###############################################################################

resource "aws_route53_zone" "this" {
  name    = var.domain_name
  comment = var.comment

  dynamic "vpc" {
    for_each = var.private_zone_vpc_ids
    content {
      vpc_id = vpc.value
    }
  }

  tags = merge(var.tags, { Name = var.domain_name })
}

resource "aws_route53_record" "this" {
  for_each = { for r in var.records : "${r.name}-${r.type}" => r }

  zone_id = aws_route53_zone.this.zone_id
  name    = each.value.name
  type    = each.value.type
  ttl     = try(each.value.alias, null) == null ? each.value.ttl : null
  records = try(each.value.alias, null) == null ? each.value.records : null

  dynamic "alias" {
    for_each = try(each.value.alias, null) == null ? [] : [each.value.alias]
    content {
      name                   = alias.value.name
      zone_id                = alias.value.zone_id
      evaluate_target_health = try(alias.value.evaluate_target_health, true)
    }
  }
}
