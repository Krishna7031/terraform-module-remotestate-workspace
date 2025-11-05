terraform {
  backend "s3" {
    bucket         = "krishna7031-terraform-state-bucket"
    key            = "ec2/terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "terraform-lock-table"
  }
 }
