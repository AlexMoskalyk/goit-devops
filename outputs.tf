output "backend_bucket_name" {
  value       = module.s3_backend.bucket_id
  description = "S3 bucket for Terraform state"
}

output "backend_dynamodb_table" {
  value       = module.s3_backend.table_name
  description = "DynamoDB table for state locking"
}

output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "Created VPC ID"
}

output "public_subnet_ids" {
  value       = module.vpc.public_subnet_ids
  description = "Public subnets"
}

output "private_subnet_ids" {
  value       = module.vpc.private_subnet_ids
  description = "Private subnets"
}

output "ecr_repository_url" {
  value       = module.ecr.repository_url
  description = "ECR repository URL"
}
