variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-2"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "CIDR block for subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "bucket_name" {
  description = "S3 bucket name for Yelp data"
  type        = string
  default     = "yelp-sample-data-2025"
}

variable "key_name" {
  description = "EC2 Key Pair name"
  type        = string
  default     = "pro2"
}