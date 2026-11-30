provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "aws-technical-interview"
      Environment = "dev"
      ManagedBy   = "terraform"
      Owner       = "DevOps-Interviewers"
      Name        = "aws-ecs"
    }
  }
}