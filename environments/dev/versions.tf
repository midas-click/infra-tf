terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "midas-dev-terraform-state"
    key          = "midas/dev/terraform.tfstate"
    region       = "us-east-2"
    profile      = "midas-dev"
    use_lockfile = true
    encrypt      = true
  }
}
