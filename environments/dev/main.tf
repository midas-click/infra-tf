locals {
  common_tags = {
    Project     = var.project
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}

module "storage" {
  source = "../../modules/storage"

  bucket_name = coalesce(var.resume_bucket_name, "${var.project}-${var.environment}-resumes")
  tags        = local.common_tags
}

module "queue" {
  source = "../../modules/queue"

  queue_name                 = coalesce(var.celery_queue_name, "${var.project}-${var.environment}-celery")
  visibility_timeout_seconds = 3600
  receive_wait_time_seconds  = 20
  tags                       = local.common_tags
}

module "ecr" {
  source = "../../modules/ecr"

  project          = var.project
  environment      = var.environment
  repository_names = var.ecr_repository_names
  tags             = local.common_tags
}

module "secrets" {
  source = "../../modules/secrets"

  project      = var.project
  environment  = var.environment
  secret_names = var.secret_names
  tags         = local.common_tags
}
