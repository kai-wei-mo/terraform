import {
  to = cloudflare_zone.main
  id = "c1323a0c615e2e3bcf42fea37d77211c"
}

import {
  to = cloudflare_zero_trust_tunnel_cloudflared.chaewon
  id = "80718bbd51e0fd86474ca1479f178bc6/ea6dccba-f1cf-4d80-9f44-a9fd6c9837ac"
}

import {
  to = cloudflare_zero_trust_tunnel_cloudflared_config.chaewon
  id = "80718bbd51e0fd86474ca1479f178bc6/ea6dccba-f1cf-4d80-9f44-a9fd6c9837ac"
}

import {
  for_each = {
    "chaewon.io"                  = "d2639fa815d1a3142c383f1cd69aa54d"
    "health.chaewon.io"           = "b3a0fec027208c8ac9b64eef48911ac5"
    "jellyfin.chaewon.io"         = "bfbae8c9627633584ec0e3d794006a0b"
    "immich.chaewon.io"           = "b31e2cfe2dd3268d00f9b5e2c7f53834"
    "phishing.chaewon.io"         = "8a3e9ac9d01197ebed4b7bc6bf650725"
    "bakery.chaewon.io"           = "132a9e63e932075f1e086ad8de085b30"
    "statements-demo.chaewon.io"  = "500aaff63afb3c1a741f1f59ecb66029"
    "investments-demo.chaewon.io" = "42d1746bf51eb4a9cdcfd5f292cdfc71"
  }

  to = cloudflare_dns_record.tunnel[each.key]
  id = "c1323a0c615e2e3bcf42fea37d77211c/${each.value}"
}

import {
  for_each = {
    "eforward1.registrar-servers.com" = "e65b435dcbd1562b9b600173fd6ae9a6"
    "eforward2.registrar-servers.com" = "69bd751e618125c1ea1ad338d158a45c"
    "eforward3.registrar-servers.com" = "9d70099f7711452e7f6de84a9e674921"
    "eforward4.registrar-servers.com" = "b653b30d97b4a09b1e7a7c03ff65ff1b"
    "eforward5.registrar-servers.com" = "b854841f3eaafef564e103fe7e9a48f0"
  }

  to = cloudflare_dns_record.mx[each.key]
  id = "c1323a0c615e2e3bcf42fea37d77211c/${each.value}"
}

import {
  for_each = {
    "brevo1._domainkey" = "eb6d0fca3c11dd91d5442eafdeefab54"
    "brevo2._domainkey" = "015274a35c08c2e5a7b8e7e239280916"
    "img"               = "421fd29829c916a394d62c44efb80654"
    "r"                 = "6e84a867f94a01e477f0036f53ebd718"
  }

  to = cloudflare_dns_record.brevo[each.key]
  id = "c1323a0c615e2e3bcf42fea37d77211c/${each.value}"
}

import {
  to = cloudflare_dns_record.home_wildcard
  id = "c1323a0c615e2e3bcf42fea37d77211c/a08380c2d68e3bcbd5d736ec851046ce"
}

import {
  to = cloudflare_dns_record.www
  id = "c1323a0c615e2e3bcf42fea37d77211c/9b00e528300f8f97b373af61d97bfce6"
}

import {
  to = cloudflare_dns_record.spf
  id = "c1323a0c615e2e3bcf42fea37d77211c/9bad81692600aec6288c8bb9ade2b830"
}

import {
  to = cloudflare_dns_record.brevo_verification
  id = "c1323a0c615e2e3bcf42fea37d77211c/a9715aca49085f17a0ee849aed1bc192"
}

import {
  to = cloudflare_dns_record.dmarc
  id = "c1323a0c615e2e3bcf42fea37d77211c/a3826a1616d1957dda490fdda8ba6c19"
}

import {
  to = cloudflare_zone_setting.always_use_https
  id = "c1323a0c615e2e3bcf42fea37d77211c/always_use_https"
}

import {
  to = cloudflare_zone_setting.min_tls_version
  id = "c1323a0c615e2e3bcf42fea37d77211c/min_tls_version"
}

import {
  to = cloudflare_bot_management.main
  id = "c1323a0c615e2e3bcf42fea37d77211c"
}

import {
  to = cloudflare_dns_record.google_search_console
  id = "c1323a0c615e2e3bcf42fea37d77211c/f65abc822d08e131872df7d84b493e79"
}
