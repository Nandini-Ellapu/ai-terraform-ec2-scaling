provider "aws" {
  region = "us-east-1"
}
resource "aws_launch_template" "app" {
  name_prefix   = "ai-lab"
  image_id      = "ami-0c02fb55956c7d316"
  instance_type = "t3.micro"

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "ai-lab-instance"
      Project = "AI-Terraform-Lab"
    }
  }
}
resource "aws_autoscaling_group" "app_asg" {
  name = "ai-lab-asg"

  desired_capacity = var.desired_capacity
  max_size         = 4
  min_size         = 1
  health_check_type = "EC2"

  vpc_zone_identifier = ["subnet-0c20e90d42d44caf0"]

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "ai-lab-ec2"
    propagate_at_launch = true
  }
}


