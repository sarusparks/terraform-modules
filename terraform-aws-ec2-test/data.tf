data "aws_ami" "custom_ami" {
  owners      = ["361769585646"]
  most_recent = true
  filter {
    name   = "name"
    values = ["surnoi-ubuntu-base-v1.0.0"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

# data "aws_ssm_parameter" "allow_all_sg_id" {
#   name = "/${var.project}/${var.environment}/allow_all_sg_id"
# }

data "aws_ssm_parameter" "allow_all_sg_id" {
  name = "/backend/security_group_id"
}


