# mcp-aws

IAM user that agentgateway uses to sign requests to the managed [AWS MCP Server](https://docs.aws.amazon.com/agent-toolkit/latest/userguide/mcp-server.html). The gateway side lives in `homelab-core-infra/agentgateway`.

The AWS MCP Server has no IAM actions of its own; this user's policies decide what the tools can do. It has `SecurityAudit` and `ViewOnlyAccess`: it can list and describe resources, but not change them or read S3 objects or secret values.

## Apply

```bash
terraform init
terraform plan
terraform apply
terraform output -json access_key
```

Seal `id` and `secret` as `accessKey` and `secretKey` of Secret `aws-mcp-caller`; see `homelab-core-infra/agentgateway/README.md`.
