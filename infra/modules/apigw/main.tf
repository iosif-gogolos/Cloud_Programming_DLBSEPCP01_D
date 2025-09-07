variable "project"{type=string}
variable "lambda_arn"{type=string}
resource "aws_apigatewayv2_api" "http" { name="${var.project}-http" protocol_type="HTTP" }
resource "aws_apigatewayv2_integration" "lambda" { api_id=aws_apigatewayv2_api.http.id integration_type="AWS_PROXY" integration_uri=var.lambda_arn payload_format_version="2.0" }
resource "aws_apigatewayv2_route" "proxy" { api_id=aws_apigatewayv2_api.http.id route_key="$default" target="integrations/${aws_apigatewayv2_integration.lambda.id}" }
resource "aws_apigatewayv2_stage" "default" { api_id=aws_apigatewayv2_api.http.id name="$default" auto_deploy=true }
output "url" { value = aws_apigatewayv2_api.http.api_endpoint }
