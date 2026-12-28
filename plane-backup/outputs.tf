output "bucket" {
  value = aws_s3_bucket.backup.bucket
}

output "access_key" {
  description = "Credentials for the backup CronJob. The secret is stored in Terraform state."
  sensitive   = true
  value = {
    id     = aws_iam_access_key.backup.id
    secret = aws_iam_access_key.backup.secret
  }
}
