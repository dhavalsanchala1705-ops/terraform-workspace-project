resource "aws_dynamodb_table" "test_dynamodb_table" {
  name           = "test-dynamodb-table"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "test_table"

  attribute {
    name = "id"
    type = "S"
  }

  tags = {
    Environment = "test"
  }
}