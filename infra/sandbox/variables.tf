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

variable "api_image_digest" {
  description = "The digest of the API image to deploy"
  type        = string
  nullable    = false
  validation {
    condition     = can(regex("^sha256:[a-f0-9]{64}$", var.api_image_digest))
    error_message = "The api_image_digest must be a valid SHA256 digest (e.g., sha256:abcdef1234567890abcdef1234567890abcdef1234567890abcdef1234567890)."
  }
}

variable "alert_email" {
  description = "The email address to send alerts to"
  type        = string
  nullable    = false
  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.alert_email))
    error_message = "The alert_email must be a valid email address."
  }
}