locals {
  ecs_resources_alarms = {
    cpu = {
      metric_name = "CPUUtilization"
      description = "Alarm when the CPU utilization is high."
    }
    memory = {
      metric_name = "MemoryUtilization"
      description = "Alarm when the memory utilization is high."
    }
  }
}

resource "aws_cloudwatch_metric_alarm" "ecs_resources_alarm" {
  for_each            = local.ecs_resources_alarms
  alarm_name          = "${var.project_name}-${var.environment}-ecs-${each.key}-alarm"
  alarm_description   = each.value.description
  namespace           = "AWS/ECS"
  metric_name         = each.value.metric_name
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  comparison_operator = "GreaterThanOrEqualToThreshold"
  threshold           = 80
  treat_missing_data  = "missing"
  dimensions = {
    ClusterName = aws_ecs_cluster.ecs_cluster.name
    ServiceName = aws_ecs_service.ecs_service.name
  }
  actions_enabled = true
  alarm_actions = [
    aws_sns_topic.alert_topic.arn
  ]
  ok_actions = [
    aws_sns_topic.alert_topic.arn
  ]
  tags = {
    Name        = "${var.project_name}-${var.environment}-ecs-${each.key}-alarm"
    Environment = var.environment
  }
}