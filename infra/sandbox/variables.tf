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

variable "ecs_min_tasks" {
  description = "The minimum number of tasks to run in the ECS service"
  type        = number
  nullable    = false
  default     = 1

  validation {
    condition = (
      var.ecs_min_tasks > 0 &&
      floor(var.ecs_min_tasks) == var.ecs_min_tasks
    )
    error_message = "The ecs_min_tasks must be a positive integer."
  }
}

variable "ecs_max_tasks" {
  description = "The maximum number of tasks to run in the ECS service"
  type        = number
  nullable    = false
  default     = 2

  validation {
    condition = (
      floor(var.ecs_max_tasks) == var.ecs_max_tasks &&
      var.ecs_max_tasks >= var.ecs_min_tasks
    )
    error_message = "The ecs_max_tasks must be a positive integer greater than or equal to ecs_min_tasks."
  }
}

variable "ecs_cpu_utilization_threshold" {
  description = "The CPU utilization threshold for scaling the ECS service"
  type        = number
  nullable    = false
  default     = 60

  validation {
    condition     = var.ecs_cpu_utilization_threshold > 0 && var.ecs_cpu_utilization_threshold < 100
    error_message = "The ecs_cpu_utilization_threshold must be a positive number between 1 and 99."
  }
}

variable "ecr_force_destroy" {
  description = "Whether to force destroy the ECR repository"
  type        = bool
  nullable    = false
  default     = false
}