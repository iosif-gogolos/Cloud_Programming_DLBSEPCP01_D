variable "project" { type=string }
data "aws_iam_policy_document" "assume" { statement { actions=["sts:AssumeRole"] principals { type="Service" identifiers=["lambda.amazonaws.com"] } } }
resource "aws_iam_role" "lambda" { name="${var.project}-lambda-role" assume_role_policy=data.aws_iam_policy_document.assume.json }
resource "aws_iam_role_policy_attachment" "basic" { role=aws_iam_role.lambda.name policy_arn="arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole" }
output "lambda_role_arn" { value = aws_iam_role.lambda.arn }
