resource "aws_s3_bucket" "test_s3_bucket" {
  bucket = "test-s3-bucket-1705"

  tags = {
    Environment = "test"
  }
}