output "queue_name" {
  value = aws_sqs_queue.celery.name
}

output "queue_url" {
  value = aws_sqs_queue.celery.url
}

output "queue_arn" {
  value = aws_sqs_queue.celery.arn
}
