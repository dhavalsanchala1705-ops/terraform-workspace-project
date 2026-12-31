resource "aws_db_instance" "prd_rds_instance" {
  identifier        = "${var.environment}-mysql-db"
  instance_class    = "db.t3.micro"
  allocated_storage = 10
  db_name           = "prd_db"
  engine            = "mysql"
  engine_version    = "8.0"
}