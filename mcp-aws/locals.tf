locals {
  aws_region = "us-east-1"

  # Metadata only. ReadOnlyAccess would also grant s3:GetObject, which exposes the access keys in kwm-terraform-state.
  policies = toset([
    "arn:aws:iam::aws:policy/SecurityAudit",
    "arn:aws:iam::aws:policy/job-function/ViewOnlyAccess",
  ])
}
