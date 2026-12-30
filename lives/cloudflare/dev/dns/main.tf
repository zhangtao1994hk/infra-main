# lives/dev/dns/main.tf

module "argocd_dns" {
  source    = "../../../../modules/cloudflare-dns"
  zone_name = "zhangtao1994hk.asia"

  dns_records = {
    "argocd_ui" = {
      name    = "argocd"
      type    = "A"
      value   = "136.115.108.105" # 你的 Traefik LB IP
      proxied = true              # 开启 Cloudflare 代理以使用其 CDN/SSL 
    }
  }
}
