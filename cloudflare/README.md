# cloudflare

This Terraform manages the `chaewon.io` zone's DNS records, go links, `www` redirect, HTTPS and robots.txt settings, and `chaewon` tunnel.

## Apply

Create an API token at <https://dash.cloudflare.com/profile/api-tokens>, limited to `chaewon.io` and its
account, with:

- **Zone > DNS > Edit**
- **Zone > Zone Settings > Edit**
- **Zone > Single Redirect > Edit**
- **Zone > Bot Management > Edit**
- **Zone > Zone > Read**
- **Account > Cloudflare Tunnel > Edit**

Then:

```bash
read -rs CLOUDFLARE_API_TOKEN && export CLOUDFLARE_API_TOKEN
terraform init
terraform plan
terraform apply

unset CLOUDFLARE_API_TOKEN
```
