variable "project"{type=string}
resource "aws_cognito_user_pool" "this" { name="${var.project}-users" }
output "user_pool_id" { value = aws_cognito_user_pool.this.id }
