resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# S3 bucket for static web hosting (mirrors Azure Storage / Web App)
resource "aws_s3_bucket" "webapp" {
  bucket = "${var.project_name}-${var.environment}-${random_string.suffix.result}"

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

resource "aws_s3_bucket_website_configuration" "webapp" {
  bucket = aws_s3_bucket.webapp.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "index.html"
  }
}

resource "aws_s3_bucket_public_access_block" "webapp" {
  bucket = aws_s3_bucket.webapp.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "public_read" {
  bucket = aws_s3_bucket.webapp.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.webapp.arn}/*"
      }
    ]
  })

  depends_on = [aws_s3_bucket_public_access_block.webapp]
}

# CloudWatch log group for monitoring (mirrors Azure Log Analytics)
resource "aws_cloudwatch_log_group" "webapp" {
  name              = "/aws/${var.project_name}/${var.environment}"
  retention_in_days = 30
}
