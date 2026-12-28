provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      ManagedBy   = "terraform"
      Environment = "prod"
      Owner       = "kai.wei.mo"
      Project     = "plane-backup"
    }
  }
}
