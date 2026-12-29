locals {
  go_links = toset(["go", "ticket", "tickets"])
}

resource "cloudflare_dns_record" "go_link" {
  for_each = local.go_links

  zone_id = cloudflare_zone.main.id
  name    = "${each.key}.go.chaewon.io"
  type    = "A"
  content = local.xps13_tailscale_ip
  ttl     = 1 # automatic
  proxied = false
  comment = "Managed by Terraform: go-links"
}
