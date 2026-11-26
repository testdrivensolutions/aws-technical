data "aws_region" "current" {}

data "aws_vpc" "this" {
  id          = var.vpc_id
  cidr_block  = ["0.0.0.0/0"] # error for candidate
}

data "aws_ssm_parameter" "ecs_ami" {
  name = "/aws/service/ecs/optimized-ami/amazon-linux-2023/recommended/image_id"
}

data "aws_default_tags" "current" {}