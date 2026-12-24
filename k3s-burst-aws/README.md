# k3s-burst-aws

EC2 nodes that join the homelab k3s cluster over Tailscale when an opted-in pod does not fit at home.

- Auto Scaling group `k3s-burst-aws`, 0 to 2 `m7i-flex.large` on-demand nodes (2 vCPU, 8 GiB)
- Launch template that joins the tailnet, then k3s
- IAM user that can only scale that group, for `homelab-core-infra/cluster-autoscaler-aws`

Nodes live in the default VPC with a public IP and no ingress, so there is no NAT gateway to pay for.
Idle cost is zero. See `homelab-core-infra/cluster-autoscaler-aws` for how a workload opts in.

## Setup

1. `tag:k3s-burst-aws` and its access rules already exist in [`../tailscale`](../tailscale/).
2. Create a Tailscale OAuth client with the `auth_keys` write scope and `tag:k3s-burst-aws`. Unlike an auth key,
   its secret does not expire after 90 days.
3. On the k3s server, create an agent-only join token (the server's `node-token` could also join as a server):

   ```bash
   sudo k3s token create --ttl 0 --description k3s-burst-aws
   ```

4. Store the secrets. They stay out of Terraform state. Paste each value, then press Ctrl-D:

   ```bash
   aws ssm put-parameter --region us-east-1 --type SecureString --name /k3s-burst-aws/tailscale-oauth-secret --value "$(cat)"
   ```

   ```bash
   aws ssm put-parameter --region us-east-1 --type SecureString --name /k3s-burst-aws/k3s-token --value "$(cat)"
   ```

   `registries-yaml` is the content of `/etc/rancher/k3s/registries.yaml` on any k3s node (Harbor login):

   ```bash
   aws ssm put-parameter --region us-east-1 --type SecureString --name /k3s-burst-aws/registries-yaml --value "$(cat)"
   ```

5. `terraform init && terraform apply`
6. Seal the autoscaler key, see `homelab-core-infra/cluster-autoscaler-aws/README.md`.

## Maintenance

- Upgrading k3s: change `k3s_version` in `locals.tf` after upgrading the server.
- Changing `instance_type` or `disk_gb`: change `allocatable` too.
- A node never joins: read its boot log.

  ```bash
  aws ec2 get-console-output --region us-east-1 --latest --output text --instance-id i-...
  ```
