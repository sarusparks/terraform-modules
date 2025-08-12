# variable "ami_id" {
#   default = ""
# }

# variable "instance_type" {
#   default = "t2.micro"
# }

# variable "security_group_id" {
#   default = ""
# }

# variable "project" {
#   default = "Logistics"
# }

# variable "environment" {
#   default = "dev"
# }

# variable "component" {
#   default = "backend"
# }

# variable "ec2_tags" {
#     default = {
#     component  = "backend",
#     created    = "saru-1153",
#     maintained = "devops-team"
#   }
# }

# variable "common_tags" {
#   type    = map(any)
#   default = {}
# }

# variable "volume_size" {
#   type    = number
#   default = 20 #20GB default
# }

# variable "username" {
#   default    = "devops"
# }

# variable "password" {
#   default    = "Surn0i@321"
# }

# variable "script_file" {
#   type        = string
#   default = "config.sh"
# }

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
  default     = ""
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "security_group_id" {
  description = "Security Group ID for the EC2 instance"
  type        = string
  default     = ""
}

variable "project" {
  description = "Project name"
  type        = string
  default     = "Logistics"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "component" {
  description = "Component name"
  type        = string
  default     = "backend"
}

variable "ec2_tags" {
  description = "Tags for the EC2 instance"
  type        = map(string)
  default = {
    component  = "backend"
    created    = "saru-1153"
    maintained = "devops-team"
  }
}

variable "common_tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
  default     = {}
}

variable "volume_size" {
  description = "Root volume size in GB"
  type        = number
  default     = 20
}

variable "username" {
  description = "Username for SSH or application"
  type        = string
  default     = "devops"
}

variable "password" {
  description = "Password for SSH or application"
  type        = string
  sensitive   = true
  default     = "Surn0i@321"
}

variable "script_file" {
  description = "Path to the script file to run"
  type        = string
  default     = "scripts/config.sh"
}
