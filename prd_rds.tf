resource "aws_db_instance" "prd_rds_instance" {
  identifier          = "${var.environment}-mysql-db"
  instance_class      = "db.t3.micro"
  allocated_storage   = 20
  storage_type        = "gp2"
  db_name             = "prddb"
  engine              = "mysql"
  engine_version      = "8.0"
  username            = var.db_username
  password            = var.db_password
  skip_final_snapshot = true
  publicly_accessible = false

  tags = {
    Environment = var.environment
    Name        = "${var.environment}-mysql-db"
  }
}