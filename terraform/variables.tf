variable "project_name" {
  description = "Prefix used to name the example resources"
  type        = string
  default     = "localemu-study"
}

variable "aws_region" {
  description = "AWS region used by localemu"
  type        = string
  default     = "us-east-1"
}

variable "aws_access_key" {
  description = "Dummy access key for local testing"
  type        = string
  default     = "AKIAIOSFODNN7EXAMPLE"
}

variable "aws_secret_key" {
  description = "Dummy secret key for local testing"
  type        = string
  default     = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
}

variable "endpoint_url" {
  description = "localemu gateway endpoint"
  type        = string
  default     = "http://localhost:4566"
}
