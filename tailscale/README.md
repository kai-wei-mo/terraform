# tailscale

Tailnet policy, settings, DNS, and device tags.
Per-machine flags (`tailscale up`, `serve`, advertised routes) are in `homelab-ansible`.

## Apply

Create a 1-day API access token at <https://login.tailscale.com/admin/settings/keys>, then:

```bash
eval "$(aws configure export-credentials --format env)"
read -rs TAILSCALE_API_KEY && export TAILSCALE_API_KEY
terraform init
terraform plan
terraform apply

unset TAILSCALE_API_KEY
```

Revoke the key when you're done.

## Changes

- **New server:** join it with an auth key for `tag:homelab`, approve it under Machines, then add it to `locals.tf`.
- **New Mac or a changed Tailscale IP:** update `hosts` in `policy.hujson` first, or the machine loses SSH and `kubectl`.
- **Locked out:** the admin console does not depend on the tailnet. Paste an earlier `policy.hujson` from git there.
