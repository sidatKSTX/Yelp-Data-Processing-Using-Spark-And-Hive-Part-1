locals {
  # Get AWS IAM user from caller identity
  iam_user_name = split("/", data.aws_caller_identity.current.arn)[1]
  
  # Common tags to be applied to all resources
  common_tags = {
    Project   = "Yelp-EMR-Analysis"
    CreatedBy = local.iam_user_name
  }
}

data "aws_caller_identity" "current" {}