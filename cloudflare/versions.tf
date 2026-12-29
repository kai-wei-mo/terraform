terraform {
  required_version = ">= 1.7.0"

  backend "s3" {
    bucket         = "kwm-terraform-state"
    key            = "cloudflare"
    dynamodb_table = "kwm-terraform-state-locks"
    region         = "us-east-1"
    encrypt        = true
  }

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.30"
    }
  }
}
