# Midas Infrastructure

Terraform setup for AWS resources used by the Midas backend and worker.

## Layout

```text
infra/
  bootstrap/dev/        # One-time Terraform state bucket
  environments/dev/     # Dev AWS resources
  modules/              # Reusable Terraform modules
```

## Prerequisites

Install Terraform and AWS CLI:

```powershell
winget install Hashicorp.Terraform
winget install Amazon.AWSCLI
```

Configure an AWS profile:

```powershell
aws configure --profile midas-dev
aws sts get-caller-identity --profile midas-dev
```

## 1. Bootstrap Remote State

Terraform cannot use an S3 backend until the state bucket exists. Create it once:

```powershell
cd infra/bootstrap/dev
terraform init
terraform apply
```

This creates:

- `midas-dev-terraform-state`
- S3 versioning
- S3 server-side encryption
- S3 public access block

## 2. Provision Dev Resources

Copy and edit vars:

```powershell
cd ../../environments/dev
Copy-Item terraform.tfvars.example terraform.tfvars
```

Then run:

```powershell
terraform init
terraform plan
terraform apply
```

This creates:

- Resume upload S3 bucket
- Celery SQS queue
- Backend and worker ECR repositories
- Secrets Manager secret placeholders

## 3. Populate Backend Environment

After apply:

```powershell
terraform output
```

Use the outputs in backend/worker runtime config:

```text
AWS_REGION
S3_BUCKET_NAME
SQS_QUEUE_URL
CELERY_BROKER_URL=sqs://
CELERY_TASK_DEFAULT_QUEUE
```

Secret values are intentionally not stored in Terraform. Populate them with AWS CLI or console:

```powershell
aws secretsmanager put-secret-value --profile midas-dev --secret-id midas/dev/backend/MONGODB_URI --secret-string "mongodb+srv://..."
aws secretsmanager put-secret-value --profile midas-dev --secret-id midas/dev/backend/PINECONE_API_KEY --secret-string "..."
aws secretsmanager put-secret-value --profile midas-dev --secret-id midas/dev/backend/LLM_API_KEY --secret-string "..."
```

## Current Scope

This first pass intentionally provisions foundation resources only. ECS/Fargate, ALB,
ACM, Route53, and CI/CD can be added after images are pushed to ECR and the runtime
shape is confirmed.
