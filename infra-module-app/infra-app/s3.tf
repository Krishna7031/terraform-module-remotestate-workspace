# S3 bucket for storing state
resource "aws_s3_bucket" "terraform_state" {
  bucket = "${var.env}-${var.bucket_name}"

  tags = {
    Name        = "${var.env}-${var.bucket_name}"
    Environment = var.env
  }
}