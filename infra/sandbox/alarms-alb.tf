resource "aws_cloudwatch_metric_alarm" "alb_unhealthy_targets_alarm" {
  alarm_name          = "${var.project_name}-${var.environment}-alb-unhealthy-targets-alarm"
  alarm_description   = "Alarm when the number of unhealthy targets in the ALB target group exceeds 0."
  namespace           = "AWS/ApplicationELB"
  metric_name         = "UnhealthyHostCount"
  statistic           = "Maximum"
  period              = 60
  evaluation_periods  = 2
  comparison_operator = "GreaterThanOrEqualToThreshold"
  threshold           = 1
  dimensions = {
    LoadBalancer = aws_lb.public.arn_suffix
    TargetGroup  = aws_lb_target_group.ecs_target_group.arn_suffix
  }
  treat_missing_data = "missing"
  actions_enabled    = true
  alarm_actions = [
    aws_sns_topic.alert_topic.arn
  ]
  ok_actions = [
    aws_sns_topic.alert_topic.arn
  ]
  tags = {
    Name        = "${var.project_name}-${var.environment}-alb-unhealthy-targets-alarm"
    Environment = var.environment
  }
}

resource "aws_cloudwatch_metric_alarm" "alb_5xx_errors_alarm" {
  alarm_name          = "${var.project_name}-${var.environment}-alb-5xx-errors-alarm"
  alarm_description   = "Alarm when the number of 5xx errors in the ALB exceeds 5 in a minute."
  namespace           = "AWS/ApplicationELB"
  metric_name         = "HTTPCode_Target_5XX_Count"
  statistic           = "Sum"
  period              = 60
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  comparison_operator = "GreaterThanOrEqualToThreshold"
  threshold           = 5
  dimensions = {
    LoadBalancer = aws_lb.public.arn_suffix
  }
  treat_missing_data = "notBreaching"
  actions_enabled    = true
  alarm_actions = [
    aws_sns_topic.alert_topic.arn
  ]
  ok_actions = [
    aws_sns_topic.alert_topic.arn
  ]
  tags = {
    Name        = "${var.project_name}-${var.environment}-alb-5xx-errors-alarm"
    Environment = var.environment
  }
}
