output "aws_region" {
  value = var.aws_region
}

output "s3_bucket_name" {
  value = module.storage.bucket_name
}

output "sqs_queue_name" {
  value = module.queue.queue_name
}

output "sqs_queue_url" {
  value = module.queue.queue_url
}

output "celery_broker_url" {
  value = "sqs://"
}

output "ecr_repository_urls" {
  value = module.ecr.repository_urls
}

output "secret_arns" {
  value = module.secrets.secret_arns
}

output "backend_env" {
  value = {
    AWS_REGION                = var.aws_region
    S3_BUCKET_NAME            = module.storage.bucket_name
    CELERY_BROKER_URL         = "sqs://"
    CELERY_TASK_DEFAULT_QUEUE = module.queue.queue_name
    SQS_QUEUE_URL             = module.queue.queue_url
    SQS_VISIBILITY_TIMEOUT    = "3600"
    SQS_WAIT_TIME_SECONDS     = "20"
    SQS_POLLING_INTERVAL      = "1"
  }
}

output "worker_env" {
  value = {
    AWS_REGION                = var.aws_region
    CELERY_BROKER_URL         = "sqs://"
    CELERY_TASK_DEFAULT_QUEUE = module.queue.queue_name
    SQS_QUEUE_URL             = module.queue.queue_url
    SQS_VISIBILITY_TIMEOUT    = "3600"
    SQS_WAIT_TIME_SECONDS     = "20"
    SQS_POLLING_INTERVAL      = "1"
  }
}
