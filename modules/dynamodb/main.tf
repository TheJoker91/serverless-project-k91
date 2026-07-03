resource "aws_dynamodb_table" "users_table" {
  name         = var.table_name
  billing_mode = var.billing_mode
  hash_key     = var.partition_key

  attribute {
    name = var.partition_key
    type = "S" # S = String type
  }

  tags = merge(
    var.common_tags,
    {
      Name = var.table_name
    }
  )
}
