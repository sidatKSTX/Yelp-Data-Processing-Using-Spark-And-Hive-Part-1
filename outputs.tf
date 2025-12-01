output "vpc_id" {
  description = "ID of the VPC"
  value       = module.networking.vpc_id
}

output "subnet_id" {
  description = "ID of the subnet"
  value       = module.networking.subnet_id
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = module.storage.bucket_name
}

output "emr_cluster_id" {
  description = "ID of the EMR cluster"
  value       = module.compute.emr_cluster_id
}

output "created_by" {
  description = "IAM user who created the resources"
  value       = local.iam_user_name
}