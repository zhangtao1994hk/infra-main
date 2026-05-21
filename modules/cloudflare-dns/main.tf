terraform {
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4.0"
    }
  }
}

data "cloudflare_zone" "this" {
  name = var.zone_name
}

resource "cloudflare_record" "records" {
  for_each = var.dns_records

  zone_id = data.cloudflare_zone.this.id
  name    = each.value.name
  content = each.value.value
  type    = each.value.type
  ttl     = each.value.ttl != null ? each.value.ttl : 1
  proxied = each.value.proxied != null ? each.value.proxied : false
}
