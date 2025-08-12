variable "ami_id" {
  default = ""
}

variable "instance_type" {
  default = "t2.micro"
}

variable "security_group_id" {
  default = ""
}

variable "project" {
  default = "Logistics"
}

variable "environment" {
  default = "dev"
}

variable "component" {
  default = "backend"
}

variable "ec2_tags" {
    default = {
    component  = "backend",
    created    = "saru-1153",
    maintained = "devops-team"
  }
}

variable "common_tags" {
  type    = map(any)
  default = {}
}

variable "volume_size" {
  type    = number
  default = 20 #20GB default
}

variable "username" {
  default    = "devops"
}

variable "password" {
  default    = "Surn0i@321"
}

variable "script_file" {
  type        = string
  default = "config.sh"
}