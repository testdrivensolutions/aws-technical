provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project     = "aws-technical-interview"
      Environment = "dev"
      ManagedBy   = "terraform"
      Owner       = "LeoBandoni"
    }
  }
}