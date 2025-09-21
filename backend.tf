terraform {
  backend "s3" {
    bucket         = "<your-unique-bucket>"   # унікальний S3 бакет
    key            = "project/terraform.tfstate"
    region         = "<region>"               # напр. us-west-2
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}

