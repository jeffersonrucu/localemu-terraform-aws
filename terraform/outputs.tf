output "s3_bucket_name" {
  description = "Name of the example S3 bucket"
  value       = aws_s3_bucket.example.bucket
}

output "dynamodb_table_name" {
  description = "Name of the example DynamoDB table"
  value       = aws_dynamodb_table.example.name
}
