locals {
  account_id = "80718bbd51e0fd86474ca1479f178bc6"
}

resource "cloudflare_zone" "main" {
  account = { id = local.account_id }
  name    = "chaewon.io"
  type    = "full"

  lifecycle {
    prevent_destroy = true
  }
}

resource "cloudflare_zone_setting" "always_use_https" {
  zone_id    = cloudflare_zone.main.id
  setting_id = "always_use_https"
  value      = "on"
}

resource "cloudflare_zone_setting" "min_tls_version" {
  zone_id    = cloudflare_zone.main.id
  setting_id = "min_tls_version"
  value      = "1.2"
}
