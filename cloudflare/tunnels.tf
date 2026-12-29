locals {
  public_hostnames = [
    "chaewon.io",
    "health.chaewon.io",
    "jellyfin.chaewon.io",
    "immich.chaewon.io",
    "phishing.chaewon.io",
    "bakery.chaewon.io",
    "statements-demo.chaewon.io",
    "investments-demo.chaewon.io",
  ]
}

resource "cloudflare_zero_trust_tunnel_cloudflared" "chaewon" {
  account_id = local.account_id
  name       = "chaewon"
  config_src = "cloudflare"

  lifecycle {
    prevent_destroy = true
  }
}

resource "cloudflare_zero_trust_tunnel_cloudflared_config" "chaewon" {
  account_id = local.account_id
  tunnel_id  = cloudflare_zero_trust_tunnel_cloudflared.chaewon.id

  config = {
    ingress = concat(
      [for hostname in local.public_hostnames : {
        hostname = hostname
        service  = "http://traefik.kube-system.svc.cluster.local:80"
      }],
      [{ service = "http_status:404" }],
    )
  }
}
