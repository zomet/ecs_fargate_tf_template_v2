variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  nullable    = false
  default     = "eu-west-1"
}
variable "environment" {
  description = "The environment name"
  type        = string
  nullable    = false
  default     = "sandbox"
}
variable "project_name" {
  description = "The name of the project"
  type        = string
  nullable    = false
  default     = "ecs_fargate_tf_template_v2"
}