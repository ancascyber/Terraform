provider "aws" {
  region = "us-east-2"
}

resource "aws_s3_bucket_policy" "current" {
  bucket = aws_s3_bucket.current.id
  policy = jsonencode({Version = "2012-10-17",
      Statement = [
        {
          "Sid"= "PublicReadGetObject",
          "Effect"= "Allow",
          "Principal"= "*",
          "Action"= "s3:GetObject",
          "Resource"= "arn:aws:s3:::acterraformprojectbucket/*"
        }
]
})
}
resource "aws_s3_bucket_website_configuration" "current" {
  bucket = aws_s3_bucket.current.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }

}
resource "aws_s3_bucket" "current" {
 }

resource "aws_s3_bucket_public_access_block" "current" {
  bucket = aws_s3_bucket.current.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

