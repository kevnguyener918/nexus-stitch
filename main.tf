terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      version = "~> 5.0"
    }
  }
}

# When environment=local, override endpoints to point at the local AWS
# emulator (MiniStack on :4566). Usage:
#   Local dev:  TF_VAR_environment=local terraform plan
#   Real AWS:   terraform plan

locals {
  is_local = var.environment == "local"
}

provider "aws" {
  region = var.aws_region

  # Local AWS emulator overrides — ignored when targeting real AWS
  skip_requesting_account_id  = local.is_local

  secret_key = local.is_local ? "test" : null

  dynamic "endpoints" {
    content {
      iam = "http://localhost:4566"
      sts = "http://localhost:4566"
      rds = "http://localhost:4566"
      eks = "http://localhost:4566"
    }
  }
}
