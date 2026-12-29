resource "cloudflare_ruleset" "redirects" {
  zone_id = cloudflare_zone.main.id
  name    = "Redirects"
  kind    = "zone"
  phase   = "http_request_dynamic_redirect"

  rules = [
    {
      ref         = "www_to_apex"
      description = "Redirect www to chaewon.io"
      expression  = "http.host eq \"www.chaewon.io\""
      action      = "redirect"
      action_parameters = {
        from_value = {
          status_code           = 301
          preserve_query_string = true
          target_url = {
            expression = "concat(\"https://chaewon.io\", http.request.uri.path)"
          }
        }
      }
    },
  ]
}
