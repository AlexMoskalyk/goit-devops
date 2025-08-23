# Backend configuration for Terraform state
# This configuration should be uncommented after creating S3 bucket and DynamoDB table

# terraform {
#   backend "s3" {
#     bucket         = "your-terraform-state-bucket"
#     key            = "lesson-5/terraform.tfstate"
#     region         = "us-east-1"
#     dynamodb_table = "terraform-state-locks"
#     encrypt        = true
#   }
# }

# Note: 
# 1. First run terraform apply to create S3 bucket and DynamoDB table
# 2. Then uncomment the backend configuration above
# 3. Run terraform init to migrate state to S3
