variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  nullable    = false
}
variable "aws_account_id" {
  description = "The AWS account ID"
  type        = string
  nullable    = false
}
variable "project_name" {
  description = "The name of the project"
  type        = string
  nullable    = false
  default     = "ecs_fargate_tf_template_v2"
}
variable "environment" {
  description = "The environment name"
  type        = string
  nullable    = false
  default     = "sandbox"
}
variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
  nullable    = false
  default     = "10.42.0.0/16"
}

variable "admin_ipv4_cidr" {
  description = "Public IPv4 address allowed to access the public ALB"
  type        = string
  nullable    = false
}

variable "ecr_repository_name" {
  description = "The name of the ECR repository"
  type        = string
  nullable    = false
  default     = "ecs-template-repo-api"
}