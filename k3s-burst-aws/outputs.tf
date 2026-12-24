output "access_key_id" {
  description = "IAM access key ID for cluster-autoscaler"
  value       = aws_iam_access_key.autoscaler.id
}

output "secret_access_key" {
  description = "IAM secret access key for cluster-autoscaler"
  value       = aws_iam_access_key.autoscaler.secret
  sensitive   = true
}
