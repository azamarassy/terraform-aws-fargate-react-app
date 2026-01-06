module "vpc" {
  source = "./modules/vpc"

  region                   = var.aws_region
  vpc_name                 = "${var.environment}-net-vpc-01"
  vpc_cidr                 = var.vpc_cidr
  enable_dns_support       = true
  enable_dns_hostnames     = true
  igw_name                 = "${var.environment}-net-igw-01"
  s3_gateway_endpoint_name = "${var.environment}-net-s3-gateway-01"
  public_route_table_name  = "${var.environment}-net-public-route-table-01"
  private_route_table_name = "${var.environment}-net-private-route-table-01"
  environment              = var.environment
  public_subnets           = var.public_subnets
  private_subnets          = var.private_subnets
}

module "vpc_endpoint" {
  source = "./modules/vpc_endpoint"
  
  region                   = var.aws_region
  vpce_sg_id               = module.sg.vpce_sg_id
  vpc_id                   = module.vpc.vpc_id  
  private_subnet_ids       = module.vpc.private_subnet_ids  
}

module "sg" {
  source = "./modules/sg"

  vpc_id           = module.vpc.vpc_id
  alb_sg_name      = "${var.environment}-net-sg-alb-01"
  alb_ingress_cidr = var.alb_ingress_source_ip
  ecs_sg_name      = "${var.environment}-net-sg-ecs-01"
  environment      = var.environment
  vpc_cidr         = var.vpc_cidr 
}

module "s3" {
  source = "./modules/s3"

  web_bucket_name           = var.web_bucket_name
  storage_bucket_name       = var.storage_bucket_name
  web_bucket_access_ip_cidr = var.s3_web_bucket_access_ip
  environment               = var.environment
}

module "iam" {
  source                       = "./modules/iam"
  aws_region                   = var.aws_region
  aws_account_id               = var.aws_account_id
  s3_access_policy_name        = "${var.environment}-sec-iam-policy-s3-access"
  dynamodb_access_policy_name  = "${var.environment}-sec-iam-policy-dynamodb-access"
  web_s3_arn                   = module.s3.web_bucket_arn
  storage_s3_arn               = module.s3.storage_bucket_arn
  dynamodb_table_arn           = module.dynamodb.table_arn
  ecs_task_execution_role_name = "${var.environment}-sec-iam-role-ecs-task-exe-01"
  ecs_task_role_name           = "${var.environment}-sec-iam-role-ecs-task-01"
  environment                  = var.environment
}

module "dynamodb" {
  source = "./modules/dynamodb"

  table_name      = "${var.environment}-app-data-table"
  hash_key        = "id"
  billing_mode    = "PAY_PER_REQUEST"
  attributes = [
    {
      name = "id"
      type = "S"
    }
  ]
  point_in_time_recovery = true
  server_side_encryption = true
  environment = var.environment
}

module "alb" {
  source = "./modules/alb"

  vpc_id                = module.vpc.vpc_id
  public_subnet_ids     = module.vpc.public_subnet_ids
  alb_name              = "${var.environment}-api-alb-01"
  alb_security_group_id = module.sg.alb_sg_id
  listener_port         = 80
  listener_protocol     = "HTTP"
  target_group_name     = "${var.environment}-api-alb-tg-01"
  target_group_port     = 3000
  target_group_protocol = "HTTP"
  health_check_path     = "/"
  environment           = var.environment
}

module "ecs" {
  source = "./modules/ecs"

  region                       = var.aws_region
  ecs_cluster_name             = "${var.environment}-api-ecs-cluster-01"
  task_definition_family       = "${var.environment}-api-ecs-task-01"
  task_cpu                     = 512
  task_memory                  = 1024
  ecs_task_execution_role_arn  = module.iam.ecs_task_execution_role_arn
  ecs_task_role_arn            = module.iam.ecs_task_role_arn
  container_name               = "${var.environment}-api-ecs-task-container-01"
  ecr_repository_url           = module.ecr.ecr_repository_url
  container_image_tag          = var.api_ecr_image_tag
  container_port               = 3000
  ecs_service_name             = "${var.environment}-api-ecs-service-01"
  desired_task_count           = 1
  private_subnet_ids           = module.vpc.private_subnet_ids
  ecs_security_group_id        = module.sg.ecs_sg_id
  alb_target_group_arn         = module.alb.target_group_arn
  dynamodb_table_name          = module.dynamodb.table_name
  s3_storage_bucket_name       = module.s3.storage_bucket_name
  environment                  = var.environment
  ecr_repository_name          = module.ecr.api_ecr_repository_name
}

module "ecr" {
  source = "./modules/ecr"

  ecr_name = "${var.environment}-api-ecr-01"
}
