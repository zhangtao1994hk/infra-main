variable "zone_name" {
  description = "域名名称，例如 example.com"
  type        = string
}

variable "dns_records" {
  description = "DNS 记录列表"
  type = map(object({
    name    = string
    type    = string
    value   = string
    ttl     = optional(number)
    proxied = optional(bool)
  }))
}
