variable "private_subnet_ids" {
  description = "Private subnet IDs across multiple AZs for the RDS subnet group"
  type        = list(string)
}

variable "db_security_group_id" {
  description = "Security group ID allowing MySQL traffic (port 3306)"
  type        = string
}

variable "db_password" {
  description = "Master password for the MySQL RDS instance"
  type        = string
  sensitive   = true
}