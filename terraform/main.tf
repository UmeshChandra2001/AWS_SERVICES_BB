# 1. Networking Layer (VPC, Subnets, IGW, NAT Gateway, Route Tables, Security Group)
module "vpc" {
  source = "./vpc"
}

# 2. Application Load Balancer Layer (ALB, Target Group, Listener)
module "load_balancer" {
  source = "./load-balancer"

  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  security_group_id = module.vpc.security_group_id
}

# 3. Compute & Notifications Layer (Launch Template, Auto Scaling Group, SNS Topic)
module "auto_scaling" {
  source = "./auto-scaling"

  vpc_id             = module.vpc.vpc_id
  private_subnet_ids = module.vpc.private_subnet_ids
  security_group_id  = module.vpc.security_group_id
  target_group_arn   = module.load_balancer.target_group_arn
}

variable "db_password" {
  description = "Password for the database"
  type        = string
  sensitive   = true
}

module "database" {
  source = "./database"

  private_subnet_ids   = module.vpc.private_subnet_ids
  db_security_group_id = module.vpc.security_group_id
  db_password          = var.db_password
}