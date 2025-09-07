variable "project"{type=string}
variable "iam_role_arn"{type=string}
variable "bucket_name"{type=string}
resource "aws_lambda_function" "api" { function_name="${var.project}-api" role=var.iam_role_arn handler="index.handler" runtime="nodejs20.x" filename="${path.module}/lambda.zip" source_code_hash=filebase64sha256("${path.module}/lambda.zip") environment{variables={BUCKET=var.bucket_name}} }
output "lambda_arn" { value = aws_lambda_function.api.arn }
