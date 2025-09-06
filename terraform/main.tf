terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"        # pin provider version (best practice)
    }
  }
  backend "s3" {
    bucket         = "iac-state-hemasree-2025"   # <-- change to your bucket
    key            = "state/terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}

provider "aws" {
  region = var.region
}

# S3 bucket for the assignment (unique name required)
resource "aws_s3_bucket" "artifact_bucket" {
  bucket = var.bucket_name
}

module "web_server" {
  source        = "./modules/web_server"
  instance_type = var.instance_type
  key_name      = var.key_name
  my_ip_cidr    = var.my_ip_cidr
}

