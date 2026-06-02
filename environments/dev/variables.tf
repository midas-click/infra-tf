variable "aws_region" {
  type    = string
  default = "us-east-2"
}

variable "aws_profile" {
  type    = string
  default = "midas-dev"
}

variable "project" {
  type    = string
  default = "midas"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "resume_bucket_name" {
  type    = string
  default = null
}

variable "celery_queue_name" {
  type    = string
  default = null
}

variable "ecr_repository_names" {
  type    = set(string)
  default = ["backend", "worker"]
}

variable "secret_names" {
  type = set(string)
  default = [
    "MONGODB_URI",
    "CLERK_JWKS_URL",
    "CLERK_ISSUER",
    "LLM_API_KEY",
    "PINECONE_API_KEY",
  ]
}
