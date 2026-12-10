output "AWS_ROLE_ARN" {
  description = "GitHub repository variable: role the workflows assume with OIDC"
  value       = aws_iam_role.github_actions.arn
}

output "ECR_REGISTRY" {
  description = "GitHub repository variable: registry the test image is pushed to"
  value       = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${var.region}.amazonaws.com"
}

output "EKS_CLUSTER_NAME" {
  description = "GitHub repository variable: cluster the test app is deployed to"
  value       = aws_eks_cluster.this.name
}

output "kubeconfig_command" {
  description = "Connect kubectl to the test cluster"
  value       = "aws eks update-kubeconfig --region ${var.region} --name ${aws_eks_cluster.this.name}"
}
