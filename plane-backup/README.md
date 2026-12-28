# Plane backup

Private S3 bucket for nightly backups of the homelab Plane.
The CronJob that writes to it lives in `homelab-core-infra/plane`.

| Bucket | IAM user | Contents |
|---|---|---|
| `kwm-plane-backup` | `plane-backup` | `postgres/plane.dump` and `uploads/` |

## Apply

```bash
terraform init
terraform plan
terraform apply
terraform output -json access_key
```

`access_key` prints `plane-backup`, with `id` (`AWS_ACCESS_KEY_ID`) and `secret` (`AWS_SECRET_ACCESS_KEY`). Put those in the sealed secrets described in the homelab Plane READMEs.
