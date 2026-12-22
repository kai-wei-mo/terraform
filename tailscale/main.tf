resource "tailscale_acl" "this" {
  acl = file("${path.module}/policy.hujson")
}

resource "tailscale_tailnet_settings" "this" {
  acls_externally_managed_on                  = false
  devices_approval_on                         = false
  devices_auto_updates_on                     = true
  devices_key_duration_days                   = 180
  users_approval_on                           = true
  users_role_allowed_to_join_external_tailnet = "admin"
  posture_identity_collection_on              = false
  https_enabled                               = false
}

resource "tailscale_dns_configuration" "this" {
  magic_dns = true
}

# --- xps13-9350: k3s server and home LAN subnet router ---

data "tailscale_device" "xps" {
  hostname = "xps13-9350"
}

resource "tailscale_device_key" "xps" {
  device_id           = data.tailscale_device.xps.node_id
  key_expiry_disabled = true
}

resource "tailscale_device_subnet_routes" "xps" {
  device_id = data.tailscale_device.xps.node_id
  routes    = ["192.168.86.0/24"]
}
