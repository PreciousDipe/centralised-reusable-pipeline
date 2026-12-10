variable "region" {
  description = "AWS region for the test environment"
  type        = string
  default     = "us-east-1"
}

variable "name" {
  description = "Name used for the cluster, VPC and other resources"
  type        = string
  default     = "reusable-pipeline-test"
}

variable "vpc_cidr" {
  description = "CIDR block of the test VPC"
  type        = string
  default     = "10.20.0.0/16"
}

variable "kubernetes_version" {
  description = "EKS Kubernetes version"
  type        = string
  default     = "1.37"
}

variable "instance_type" {
  description = "Worker node instance type"
  type        = string
  default     = "t3.medium"
}

variable "node_count" {
  description = "Number of worker nodes"
  type        = number
  default     = 2
}

variable "github_repository" {
  description = "The team repo (owner/name) running caller-example's ci-cd.yml, whose jobs may assume the deploy role"
  type        = string
  default     = "PreciousDipe/caller-example"
}

variable "github_subjects" {
  description = "Branch and environment of github_repository that may assume the role"
  type        = list(string)
  default     = ["ref:refs/heads/main", "environment:production"]
}

variable "ecr_repository" {
  description = "ECR repository the test app image is pushed to"
  type        = string
  default     = "test-app"
}
