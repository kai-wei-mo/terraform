output "access_key" {
  description = "agentgateway credentials for the AWS MCP Server. The secret is stored in Terraform state."
  sensitive   = true
  value = {
    id     = aws_iam_access_key.this.id
    secret = aws_iam_access_key.this.secret
  }
}
