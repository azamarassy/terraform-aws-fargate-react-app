output "alb_sg_id" {
  description = "ID of the ALB Security Group"
  value       = aws_security_group.alb_sg.id
}

output "ecs_sg_id" {
  description = "ID of the ECS Security Group"
  value       = aws_security_group.ecs_sg.id
}


output "vpce_sg_id" {
  value = aws_security_group.vpce_sg.id
}
