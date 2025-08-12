resource "aws_ssm_parameter" "backend_sg_id" {
  name  = "/backend/security_group_id"
  type  = "String"
  value = module.backend.sg_id
}
