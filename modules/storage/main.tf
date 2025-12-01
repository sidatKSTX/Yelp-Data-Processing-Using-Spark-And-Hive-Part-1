resource "aws_s3_bucket" "yelp_data_bucket" {
  bucket        = var.bucket_name
  force_destroy = true

  tags = {
    Name      = "yelp-sample-bucket"
    CreatedBy = var.created_by
  }
}

locals {
  sample_files = fileset("${path.root}/sample_data", "*.json")
}

resource "aws_s3_object" "sample_jsons" {
  for_each = { for file in local.sample_files : file => file }

  bucket       = aws_s3_bucket.yelp_data_bucket.id
  key          = each.key
  source       = "${path.root}/sample_data/${each.value}"
  etag         = filemd5("${path.root}/sample_data/${each.value}")
  content_type = "application/json"

  tags = {
    CreatedBy = var.created_by
  }
}