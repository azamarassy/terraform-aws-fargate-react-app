resource "aws_ecs_cluster" "main" {
  name = var.ecs_cluster_name

  setting {
    name  = "containerInsights"
    value = "disabled"
  }

  tags = {
    Name        = var.ecs_cluster_name
    Environment = var.environment
  }
}

resource "aws_ecs_task_definition" "api_task" {
  family                   = var.task_definition_family
  cpu                      = var.task_cpu
  memory                   = var.task_memory
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  execution_role_arn       = var.ecs_task_execution_role_arn
  task_role_arn            = var.ecs_task_role_arn

  container_definitions = jsonencode([
    {
      name        = var.container_name,
      image       = "${var.ecr_repository_url}:${var.container_image_tag}", # ECRリポジトリのURLを使用
      essential   = true,
      portMappings = [
        {
          containerPort = var.container_port,
          hostPort      = var.container_port,
          protocol      = "tcp"
        }
      ],
      environment = [
        {
          name  = "DYNAMODB_TABLE_NAME",
          value = var.dynamodb_table_name
        },
        {
          name  = "AWS_REGION",
          value = var.region
        },
        {
          name = "S3_BUCKET",
          value = var.s3_storage_bucket_name
        },
      ],
      logConfiguration = {
        logDriver = "awslogs",
        options = {
          "awslogs-group"         = "/ecs/${var.task_definition_family}", # CloudWatch Logsグループ名
          "awslogs-region"        = var.region,
          "awslogs-stream-prefix" = "ecs"
        }
      }
    }
  ])

  tags = {
    Name        = var.task_definition_family
    Environment = var.environment
  }
}

resource "aws_cloudwatch_log_group" "ecs_log_group" {
  name              = "/ecs/${var.task_definition_family}"
  retention_in_days = 1 # ログ保持期間（任意）

  tags = {
    Name        = "/ecs/${var.task_definition_family}"
    Environment = var.environment
  }
}


resource "aws_ecs_service" "api_service" {
  name            = var.ecs_service_name
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.api_task.arn
  desired_count   = var.desired_task_count
  launch_type     = "FARGATE"
  platform_version = "LATEST"

  lifecycle {
    ignore_changes = [task_definition]
  }

  network_configuration {
    subnets         = var.private_subnet_ids
    security_groups = [var.ecs_security_group_id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = var.alb_target_group_arn
    container_name   = var.container_name
    container_port   = var.container_port
  }

  tags = {
    Name        = var.ecs_service_name
    Environment = var.environment
  }
}
