provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Environment = var.environment
      Managed_by  = "Terraform"
      Owner       = "Ortiz"
      Project     = var.project_name
      Region      = local.region
    }
  }
}

# terraform {
#   backend "s3" {
#     bucket = "nome-do-bucket-state"
#     key    = "application/.tfstate"
#     region = "us-east-1"
#   }
# }
