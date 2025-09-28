############################################################
# AWS Provider Configuration
############################################################
provider "aws" {
  region  = "us-east-1"
  profile = "default"
}

# Optional: Remote state in S3 (for team collaboration)
terraform {
  backend "s3" {
    bucket = "my-terraform-state-0001"
    key    = "ubuntu-ec2/terraform.tfstate"
    region = "us-east-1"
    #dynamodb_table = "terraform-locks"  <<<<<<<Deprecated Parameter
    use_lockfile = true
    encrypt      = true
  }
}
