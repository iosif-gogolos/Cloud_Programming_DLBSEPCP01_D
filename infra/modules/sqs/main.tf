variable "project" { type=string }
resource "aws_sqs_queue" "changes" { name="${var.project}-changes" }
output "queue_url" { value = aws_sqs_queue.changes.id }
