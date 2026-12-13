resource "aws_db_subnet_group" "BB_DB_Subnet_Group" {
  name       = "bb-db-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "BB_DB_Subnet_Group"
  }
}

resource "aws_db_instance" "BB_DB" {
  identifier             = "bb-db-instance"
  engine                 = "mysql"
  engine_version         = "8.4"
  instance_class         = "db.t3.micro"
  storage_type           = "gp2"
  allocated_storage      = 20

  db_name                = "bloodbank"
  username               = "admin"
  password               = var.db_password

  db_subnet_group_name   = aws_db_subnet_group.BB_DB_Subnet_Group.name
  parameter_group_name   = "default.mysql8.4"
  vpc_security_group_ids = [var.db_security_group_id]
  publicly_accessible    = false
  skip_final_snapshot    = true

  tags = {
    Name = "BB_DB"
  }
}