# resource "aws_instance" "main" {
#   ami                    = var.ami_id
#   instance_type          = var.instance_type
#   vpc_security_group_ids = local.security_group_ids
#   subnet_id              = var.subnet_id

#   root_block_device {
#     volume_size = var.volume_size
#   }

#   tags = merge(
#     local.common_tags,
#     var.ec2_tags,
#     {
#       Name = "${var.project}-${var.environment}-${var.component}"
#     }
#   )
# }

# resource "terraform_data" "main" {
#   triggers_replace = [aws_instance.main.id]
#   provisioner "file" {
#     connection {
#       type     = "ssh"
#       user     = var.username
#       password = var.password
#       host     = aws_instance.main.public_ip
#       timeout  = "5m"
#     }
#     source      = var.script_file
#     destination = "/tmp/config.sh"
#   }
#   provisioner "remote-exec" {
#     connection {
#       type     = "ssh"
#       user     = var.username
#       password = var.password
#       host     = aws_instance.main.public_ip
#       timeout  = "5m"
#     }
#     inline = [
#       "chmod +x /tmp/config.sh",
#       "/tmp/config.sh"
#     ]
#   }
# }
resource "aws_instance" "main" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = local.security_group_ids
  subnet_id              = var.subnet_id

  root_block_device {
    volume_size = var.volume_size
  }

  tags = merge(
    local.common_tags,
    var.ec2_tags,
    {
      Name = "${var.project}-${var.environment}-${var.component}"
    }
  )

  # Upload script to EC2
  provisioner "file" {
    connection {
      type     = "ssh"
      user     = var.username
      password = var.password
      host     = self.public_ip
      timeout  = "5m"
    }

    # Use path.root so script can be outside the module
    source      = pathexpand("${path.root}/${var.script_file}")
    destination = "/tmp/config.sh"
  }
}

resource "terraform_data" "main" {
  triggers_replace = [aws_instance.main.id]

  # Run the uploaded script
  provisioner "remote-exec" {
    connection {
      type     = "ssh"
      user     = var.username
      password = var.password
      host     = aws_instance.main.public_ip
      timeout  = "5m"
    }
    inline = [
      "ls -l /tmp",              # debug
      "chmod +x /tmp/config.sh",
      "/tmp/config.sh"
    ]
  }
}
