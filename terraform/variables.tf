variable "aws_region" {
  description = "Region deploying to"
  type        = string
  default="eu-west-2" # error for candidate
}

variable "name" {
  description = "Naming resources"
  type        = string
  default     = "aws-ecs"
}

variable "instance_type" {
  description = "Size of instance to be used"
  type        = string
  default     = "t3.micro"
}

variable "instance_count" {
  type    = number
  default = 2
}

variable "vpc_id" {
  description = "VPC deploying to"
  type        = string
}

variable "private_subnet_ids" {
  description = "EC2 subnets (private)"
  type        = list(string)
}

variable "container_image" {
  description = "Image for the test service"
  type        = string
  default     = "public.ecr.aws/nginx/nginx:stable"
}

variable "container_port" {
  type    = number
  default = 22 # error for candidate
}
