resource "cloudflare_dns_record" "tunnel" {
  for_each = toset(local.public_hostnames)

  zone_id = cloudflare_zone.main.id
  name    = each.key
  type    = "CNAME"
  content = "${cloudflare_zero_trust_tunnel_cloudflared.chaewon.id}.cfargotunnel.com"
  ttl     = 1
  proxied = true
}

locals {
  xps13_tailscale_ip = "100.112.46.91"
}

resource "cloudflare_dns_record" "home_wildcard" {
  zone_id = cloudflare_zone.main.id
  name    = "*.home.chaewon.io"
  type    = "A"
  content = local.xps13_tailscale_ip
  ttl     = 1
  proxied = false
  comment = "tailscale"
}

resource "cloudflare_dns_record" "www" {
  zone_id = cloudflare_zone.main.id
  name    = "www.chaewon.io"
  type    = "CNAME"
  content = "chaewon.io"
  ttl     = 1
  proxied = true
}

resource "cloudflare_dns_record" "mx" {
  for_each = {
    "eforward1.registrar-servers.com" = 10
    "eforward2.registrar-servers.com" = 10
    "eforward3.registrar-servers.com" = 10
    "eforward4.registrar-servers.com" = 15
    "eforward5.registrar-servers.com" = 20
  }

  zone_id  = cloudflare_zone.main.id
  name     = "chaewon.io"
  type     = "MX"
  content  = each.key
  priority = each.value
  ttl      = 1
  proxied  = false
}

resource "cloudflare_dns_record" "spf" {
  zone_id = cloudflare_zone.main.id
  name    = "chaewon.io"
  type    = "TXT"
  content = "\"v=spf1 include:spf.efwd.registrar-servers.com ~all\""
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "brevo" {
  for_each = {
    "brevo1._domainkey" = "b1.chaewon-io.dkim.brevo.com"
    "brevo2._domainkey" = "b2.chaewon-io.dkim.brevo.com"
    "img"               = "chaewon-io.img.brand.brevosend.com"
    "r"                 = "chaewon-io.r.brand.brevosend.com"
  }

  zone_id = cloudflare_zone.main.id
  name    = "${each.key}.chaewon.io"
  type    = "CNAME"
  content = each.value
  ttl     = 3600
  proxied = false
}

resource "cloudflare_dns_record" "brevo_verification" {
  zone_id = cloudflare_zone.main.id
  name    = "chaewon.io"
  type    = "TXT"
  content = "\"brevo-code:1d0e271d4d10d4bebd8c1fd1ba3873db\""
  ttl     = 3600
  proxied = false
}

resource "cloudflare_dns_record" "dmarc" {
  zone_id = cloudflare_zone.main.id
  name    = "_dmarc.chaewon.io"
  type    = "TXT"
  content = "\"v=DMARC1; p=none; rua=mailto:rua@dmarc.brevo.com\""
  ttl     = 3600
  proxied = false
}

resource "cloudflare_dns_record" "google_search_console" {
  zone_id = cloudflare_zone.main.id
  name    = "chaewon.io"
  type    = "TXT"
  content = "\"google-site-verification=ONVB8NbG1aDqUrr1lbph0D1AmzJH5DVQv-1ABtE6FAg\""
  ttl     = 3600
  proxied = false
}
