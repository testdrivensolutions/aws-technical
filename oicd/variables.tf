variable "region" {
  description = "Region deploying to"
  type        = string
  default     = "eu-west-2"
}

variable "github_repo" {
  description = "The GitHub repository name"
  type        = string
}

variable "state_bucket_name" {
  description = "The name of the S3 bucket for storing Terraform state"
  type        = string
}

variable "state_bucket_key_prefix" {
  description = "The prefix for the S3 bucket key for storing Terraform state"
  type        = string
}