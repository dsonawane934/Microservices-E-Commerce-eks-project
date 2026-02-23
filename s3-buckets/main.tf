provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "bucket1" {
  bucket = "dnyaneshwar14343123"

  tags = {
    Name        = "dnyaneshwar14343123"
    Environment = "dev"
  }
}

resource "aws_s3_bucket_versioning" "bucket1_versioning" {
  bucket = aws_s3_bucket.bucket1.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket" "bucket2" {
  bucket = "dnyaneshwar26868123"

  tags = {
    Name        = "dnyaneshwar26868123"
    Environment = "dev"
  }
}

resource "aws_s3_bucket_versioning" "bucket2_versioning" {
  bucket = aws_s3_bucket.bucket2.id
  versioning_configuration {
    status = "Enabled"
  }
}
resource "aws_key_pair" "devops_key" {
  key_name   = "devops-key"
  public_key = file("C:/Users/DevOps/.ssh/id_ed25519.pub")
}