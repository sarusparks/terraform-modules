variable "sg_name" {
  default = "Logistics-backend"
}

variable "project" {
  default = "Logistics"
}




variable "environment" {
  default = "dev"
}

variable "vpc_id" {
  default = ""
}

variable "sg_tags" {
  default = {
    component     = "Logistics-backend"
    created_by    = "saru-1153"
    maintained_by = "devops-team"
  }
}

variable "backend_ports" {
  type    = list(any)
  default = [22, 80, 443, 8080]
}