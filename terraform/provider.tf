provider "aws" {
  region     = var.aws_region
  access_key = var.aws_access_key
  secret_key = var.aws_secret_key

  # Point every call at localemu instead of real AWS
  s3_use_path_style           = true
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    s3             = var.endpoint_url
    dynamodb       = var.endpoint_url
    lambda         = var.endpoint_url
    sqs            = var.endpoint_url
    sns            = var.endpoint_url
    iam            = var.endpoint_url
    sts            = var.endpoint_url
    cloudwatch     = var.endpoint_url
    cloudformation = var.endpoint_url
    secretsmanager = var.endpoint_url
    stepfunctions  = var.endpoint_url
    kinesis        = var.endpoint_url
    apigateway     = var.endpoint_url
    ec2            = var.endpoint_url
    route53        = var.endpoint_url
  }
}
