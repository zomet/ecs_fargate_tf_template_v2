output "aws_region" {
  description = "The AWS region to deploy resources in"
  value       = var.aws_region
}

output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "The CIDR block for the VPC"
  value       = aws_vpc.main.cidr_block
}

output "public_subnet" {
  description = "subnet instanciated for the public ALB"
  value = {
    for key, subnet in aws_subnet.public : key => {
      id                = subnet.id
      availability_zone = subnet.availability_zone
      cidr_block        = subnet.cidr_block
    }
  }
}

output "private_subnet" {
  description = "subnet instanciated for the private ecs tasks"
  value = {
    for key, subnet in aws_subnet.private : key => {
      id                = subnet.id
      availability_zone = subnet.availability_zone
      cidr_block        = subnet.cidr_block
    }
  }
}

output "internet_gateway_id" {
  description = "The ID of the Internet Gateway"
  value       = aws_internet_gateway.main.id
}

output "public_route_table_id" {
  description = "The ID of the public route table"
  value       = aws_route_table.public.id
}

output "alb_dns_name" {
  description = "AWS-generated DNS name of the sandbox ALB."
  value       = aws_lb.public.dns_name
}

output "alb_http_url" {
  description = "Temporary HTTP endpoint for sandbox connectivity tests."
  value       = "http://${aws_lb.public.dns_name}"
}

output "alb_arn" {
  description = "ARN of the sandbox ALB."
  value       = aws_lb.public.arn
}

output "alb_security_group_id" {
  description = "ID of the security group attached to the sandbox ALB."
  value       = aws_security_group.alb_sg.id
}

output "waf_web_acl_id" {
  description = "ID of the WAF Web ACL associated with the sandbox ALB."
  value       = aws_wafv2_web_acl.waf.id
}

output "waf_web_acl_arn" {
  description = "ARN of the WAF Web ACL associated with the sandbox ALB."
  value       = aws_wafv2_web_acl.waf.arn
}

output "aws_waf_log_group_name" {
  description = "Name of the CloudWatch log group for WAF logs."
  value       = aws_cloudwatch_log_group.waf_logs.name
}

output "ecr_repository_name" {
  description = "The name of the ECR repository"
  value       = aws_ecr_repository.api.name
}

output "ecr_repository_url" {
  description = "The URL of the ECR repository"
  value       = aws_ecr_repository.api.repository_url
}

output "ecr_repository_arn" {
  description = "The ARN of the ECR repository"
  value       = aws_ecr_repository.api.arn
}

output "ecs_cluster_name" {
  description = "The name of the ECS cluster"
  value       = aws_ecs_cluster.ecs_cluster.name
}

output "ecs_cluster_arn" {
  description = "The ARN of the ECS cluster"
  value       = aws_ecs_cluster.ecs_cluster.arn
}

output "ecs_service_name" {
  description = "Name of the application ECS service."
  value       = aws_ecs_service.ecs_service.name
}

output "ecs_api_log_group_name" {
  description = "CloudWatch Logs group for the application."
  value       = aws_cloudwatch_log_group.ecs_logs.name
}

output "api_target_group_arn" {
  description = "ARN of the application target group."
  value       = aws_lb_target_group.ecs_target_group.arn
}

output "alb_unhealthy_alarm_name" {
  description = "Name of the CloudWatch alarm monitoring unhealthy ALB targets."
  value       = aws_cloudwatch_metric_alarm.alb_unhealthy_targets_alarm.alarm_name
}

output "operations_sns_topic_arn" {
  description = "SNS topic used for operational notifications."
  value       = aws_sns_topic.alert_topic.arn
}

output "operations_dashboard_name" {
  description = "CloudWatch operations dashboard name."
  value       = aws_cloudwatch_dashboard.dashboard.dashboard_name
}


