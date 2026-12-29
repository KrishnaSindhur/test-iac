terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
#   backend "http" {
#     address = "https://qa.harness.io/gateway/iacm/api/orgs/default/projects/Krishna_Test_Project/workspaces/testworskpace/terraform-backend?accountIdentifier=25NKDX79QPC-YTyninmxRQ"
#     username = "harness"
#     lock_address = "https://qa.harness.io/gateway/iacm/api/orgs/default/projects/Krishna_Test_Project/workspaces/testworskpace/terraform-backend/lock?accountIdentifier=25NKDX79QPC-YTyninmxRQ"
#     lock_method = "POST"
#     unlock_address = "https://qa.harness.io/gateway/iacm/api/orgs/default/projects/Krishna_Test_Project/workspaces/testworskpace/terraform-backend/lock?accountIdentifier=25NKDX79QPC-YTyninmxRQ"
#     unlock_method = "DELETE"
#   }
}

provider "aws" {
  region = var.aws_region
}

data "aws_caller_identity" "current" {}

resource "aws_instance" "example" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "opentofu-ec2-demo"
  }
}

output "aws_account_id" {
  description = "AWS account ID from caller identity data source"
  value       = data.aws_caller_identity.current.account_id
}

output "test_value" {
  description = "Value read from vars/test.tfvars"
  value       = var.test_value
}