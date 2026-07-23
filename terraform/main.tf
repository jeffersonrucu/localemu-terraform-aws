# Example resources to get you started.
# These run entirely against localemu — no real AWS account, no cost.
# Change, extend, or delete them as you learn.

# --- S3: a simple object storage bucket ---
resource "aws_s3_bucket" "example" {
  bucket = "${var.project_name}-bucket"
}

resource "aws_s3_bucket_versioning" "example" {
  bucket = aws_s3_bucket.example.id

  versioning_configuration {
    status = "Enabled"
  }
}

# --- DynamoDB: a NoSQL table with a single partition key ---
resource "aws_dynamodb_table" "example" {
  name         = "${var.project_name}-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }
}
