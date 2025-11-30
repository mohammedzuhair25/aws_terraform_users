provider "aws" {
     region = "me-central-1"
     skip_credentials_validation = false
     skip_requesting_account_id  = false

}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.23.0"
    }
  }
}