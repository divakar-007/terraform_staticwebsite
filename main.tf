#s3
resource "aws_s3_bucket" "mybuck" {
  bucket = var.bucketname
}

resource "aws_s3_bucket_ownership_controls" "mybuck_ownership" {
  bucket = aws_s3_bucket.mybuck.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_public_access_block" "mybuck_public_access_block" {
  bucket = aws_s3_bucket.mybuck.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_acl" "mybuck_acl" {
  depends_on = [
    aws_s3_bucket_ownership_controls.mybuck_ownership,
    aws_s3_bucket_public_access_block.mybuck_public_access_block,
  ]

  bucket = aws_s3_bucket.mybuck.id
  acl    = "public-read"
}

resource "aws_s3_object" "index" {
  bucket = aws_s3_bucket.mybuck.id
  key    = "index.html"
  source = "index.html"
  acl = "public-read"
  content_type = "text/html"
}

resource "aws_s3_object" "error" {
  bucket = aws_s3_bucket.mybuck.id
  key    = "error.html"
  source = "error.html"
  acl = "public-read"
  content_type = "text/html"
}

resource "aws_s3_object" "vijay" {
  bucket = aws_s3_bucket.mybuck.id
  key    = "vijay.png"
  source = "vijay.png"
  acl = "public-read"
}

resource "aws_s3_bucket_website_configuration" "mybuck_website" {
  bucket = aws_s3_bucket.mybuck.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }

  depends_on = [ aws_s3_bucket_acl.mybuck_acl ]
}