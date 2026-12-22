resource "tailscale_acl" "this" {
  acl = file("${path.module}/policy.hujson")
}

resource "tailscale_tailnet_settings" "this" {
  acls_externally_managed_on                  = true
  devices_approval_on                         = true # a leaked auth key alone cannot add a device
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

# --- Devices (each must already have joined the tailnet) ---

data "tailscale_device" "this" {
  for_each = local.device_tags
  hostname = each.key
}

resource "tailscale_device_tags" "this" {
  for_each = local.device_tags

  device_id = data.tailscale_device.this[each.key].node_id
  tags      = [each.value]

  depends_on = [tailscale_acl.this] # a tag must exist in tagOwners first
}

resource "tailscale_device_key" "homelab" {
  for_each = toset([for host, tag in local.device_tags : host if tag == "tag:homelab"])

  device_id           = data.tailscale_device.this[each.key].node_id
  key_expiry_disabled = true
}

resource "tailscale_device_subnet_routes" "xps" {
  device_id = data.tailscale_device.this["xps13-9350"].node_id
  routes    = ["192.168.86.0/24"]
}
