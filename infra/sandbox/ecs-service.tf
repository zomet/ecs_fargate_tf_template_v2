resource "aws_ecs_service" "ecs_service" {
  name                               = "${var.project_name}-${var.environment}-ecs-service"
  cluster                            = aws_ecs_cluster.ecs_cluster.id
  task_definition                    = aws_ecs_task_definition.ecs_task_definition.arn
  desired_count                      = var.ecs_min_tasks
  launch_type                        = "FARGATE"
  platform_version                   = "1.4.0"
  enable_execute_command             = false
  deployment_minimum_healthy_percent = 100
  deployment_maximum_percent         = 200
  health_check_grace_period_seconds  = 60
  wait_for_steady_state              = true
  deployment_circuit_breaker {
    enable   = true
    rollback = true
  }
  network_configuration {
    subnets         = [for subnet in aws_subnet.private : subnet.id]
    security_groups = [aws_security_group.ecs_sg.id]
  }
  load_balancer {
    target_group_arn = aws_lb_target_group.ecs_target_group.arn
    container_name   = "api-container"
    container_port   = 8080
  }
  depends_on = [
    aws_lb_listener.public_http,
    aws_iam_role_policy.ecs_task_execution_policy,
    aws_route.private_internet,
    aws_route_table_association.private,
    aws_vpc_security_group_egress_rule.ecs_http,
    aws_vpc_security_group_egress_rule.ecs_to_alb,
    aws_vpc_security_group_ingress_rule.ecs_from_alb
  ]
  timeouts {
    create = "20m"
    update = "20m"
  }
  lifecycle {
    ignore_changes = [
      desired_count
    ]
  }
  tags = {
    Name        = "${var.project_name}-${var.environment}-ecs-service"
    Environment = var.environment
  }
}
