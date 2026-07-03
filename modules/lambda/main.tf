# Create a ZIP archive of Lambda function code
data "archive_file" "lambda_code" {
  type        = "zip"
  source_dir  = path.module
  output_path = "${path.module}/lambda_function.zip"

  # Include only the Python files
  excludes = ["main.tf", "variables.tf", "outputs.tf", "lambda_function.zip", ".terraform"]
}

# Create the Lambda function
resource "aws_lambda_function" "serverless_api" {
  filename         = data.archive_file.lambda_code.output_path
  function_name    = var.function_name
  role             = var.lambda_role_arn
  handler          = "lambda_function.lambda_handler"
  source_code_hash = data.archive_file.lambda_code.output_base64sha256
  runtime          = var.runtime
  memory_size      = var.memory_size
  timeout          = var.timeout

  environment {
    variables = {
      DYNAMODB_TABLE = var.dynamodb_table_name
    }
  }

  tags = merge(
    var.tags,
    {
      Name = var.function_name
    }
  )

  depends_on = [data.archive_file.lambda_code]
}
