resource "aws_launch_template" "ecs" {
  name_prefix            = "${var.name}-ecs"
  image_id               = data.aws_ssm_parameter.ecs_ami.value
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.instances.id]

  iam_instance_profile {
    arn = aws_iam_instance_profile.instance.arn
  }

  tag_specifications {
    resource_type = "instance"
    tags          = data.aws_default_tags.current.tags
    name          = "aws-ecs-ec2"
  }

  tag_specifications {
    resource_type = "volume"
    tags          = data.aws_default_tags.current.tags
  }

  user_data = base64encode("#!/bin/bash\necho ECS_CLUSTER=${aws_ecs_cluster.this.name} >> /etc/ecs/ecs.config\n")
}

resource "aws_autoscaling_group" "ecs" {
  name                = "${var.name}-ecs-asg"
  vpc_zone_identifier = var.private_subnet_ids
  min_size            = var.instance_count
  max_size            = var.instance_count
  desired_capacity    = var.instance_count

  launch_template {
    id      = aws_launch_template.ecs.id
    version = "$Latest"
  }
}
