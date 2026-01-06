############################
# ALB Security Group
############################
resource "aws_security_group" "alb_sg" {
  vpc_id      = var.vpc_id
  name        = var.alb_sg_name
  description = "Security group for ALB"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.alb_ingress_cidr]
    description = "Allow HTTP access from specific IP"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = var.alb_sg_name
    Environment = var.environment
  }
}

############################
# ECS Security Group
############################
resource "aws_security_group" "ecs_sg" {
  vpc_id      = var.vpc_id
  name        = var.ecs_sg_name
  description = "Security group for ECS tasks"

  ingress {
    from_port       = 3000
    to_port         = 3000
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
    description     = "Allow app access from ALB"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = var.ecs_sg_name
    Environment = var.environment
  }
}

############################
# ✅ 追加：VPC Endpoint 用 Security Group
############################
resource "aws_security_group" "vpce_sg" {
  vpc_id      = var.vpc_id
  name        = "${var.environment}-vpce-sg"
  description = "Security group for VPC Interface Endpoints"

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
    description = "Allow HTTPS from VPC"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.environment}-vpce-sg"
    Environment = var.environment
  }
}
