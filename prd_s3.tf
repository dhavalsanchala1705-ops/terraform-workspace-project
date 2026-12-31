resource "aws_s3_bucket" "prd_s3_bucket" {
  bucket = "prd-s3-bucket-1705"

  tags = {
    Environment = "prd"
  }
}