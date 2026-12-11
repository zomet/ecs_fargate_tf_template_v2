resource "aws_appautoscaling_target" "ecs_autoscaling" {
  service_namespace  = "ecs"
  scalable_dimension = "ecs:service:DesiredCount"

  resource_id = "service/${aws_ecs_cluster.ecs_cluster.name}/${aws_ecs_service.ecs_service.name}"

  min_capacity = var.ecs_min_tasks
  max_capacity = var.ecs_max_tasks

  tags = {
    Name        = "${var.project_name}-${var.environment}-ecs-autoscaling"
    Environment = var.environment
  }
}

resource "aws_appautoscaling_policy" "ecs_autoscaling_cpu_policy" {
  name               = "${var.project_name}-${var.environment}-ecs-autoscaling-policy"
  policy_type        = "TargetTrackingScaling"
  service_namespace  = aws_appautoscaling_target.ecs_autoscaling.service_namespace
  scalable_dimension = aws_appautoscaling_target.ecs_autoscaling.scalable_dimension
  resource_id        = aws_appautoscaling_target.ecs_autoscaling.resource_id
  target_tracking_scaling_policy_configuration {
    target_value = var.ecs_cpu_utilization_threshold
    predefined_metric_specification {
      predefined_metric_type = "ECSServiceAverageCPUUtilization"
    }
    scale_in_cooldown  = 300
    scale_out_cooldown = 60
    disable_scale_in   = false
  }
}
