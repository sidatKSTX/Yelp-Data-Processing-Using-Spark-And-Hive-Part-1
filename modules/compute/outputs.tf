output "emr_cluster_id" {
  description = "ID of the EMR cluster"
  value       = aws_emr_cluster.emr_cluster.id
}

output "emr_cluster_arn" {
  description = "ARN of the EMR cluster"
  value       = aws_emr_cluster.emr_cluster.arn
}