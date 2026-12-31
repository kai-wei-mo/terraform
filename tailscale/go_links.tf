resource "tailscale_dns_configuration" "this" {
  magic_dns    = true
  search_paths = ["go.chaewon.io"]
}
