resource "aws_cloudwatch_dashboard" "dashboard" {
  dashboard_name = "${var.project_name}-${var.environment}-dashboard"
  dashboard_body = jsonencode({
    widgets = [
      {
        type   = "alarm"
        x      = 0
        y      = 0
        width  = 24
        height = 3
        properties = {
          title = "Operational Alarms"
          alarms = [
            aws_cloudwatch_metric_alarm.ecs_resources_alarm["cpu"].arn,
            aws_cloudwatch_metric_alarm.ecs_resources_alarm["memory"].arn,
            aws_cloudwatch_metric_alarm.alb_unhealthy_targets_alarm.arn,
            aws_cloudwatch_metric_alarm.alb_5xx_errors_alarm.arn
          ]
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 3
        width  = 12
        height = 6
        properties = {
          title = "ECS CPU Utilization"
          metrics = [
            ["AWS/ECS", "CPUUtilization", "ClusterName", aws_ecs_cluster.ecs_cluster.name, "ServiceName", aws_ecs_service.ecs_service.name]
          ]
          period = 60
          stat   = "Average"
          view   = "timeSeries"
          region = var.aws_region
          yAxis = {
            left = {
              label = "CPU Utilization (%)"
              min   = 0
              max   = 100
            }
          }
        }
      },
      {
        type   = "metric"
        x      = 12
        y      = 3
        width  = 12
        height = 6
        properties = {
          title = "ECS Memory Utilization"
          metrics = [
            ["AWS/ECS", "MemoryUtilization", "ClusterName", aws_ecs_cluster.ecs_cluster.name, "ServiceName", aws_ecs_service.ecs_service.name]
          ]
          period = 60
          stat   = "Average"
          view   = "timeSeries"
          region = var.aws_region
          yAxis = {
            left = {
              label = "Memory Utilization (%)"
              min   = 0
              max   = 100
            }
          }
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 9
        width  = 12
        height = 6
        properties = {
          title = "ALB Unhealthy Hosts"
          metrics = [
            ["AWS/ApplicationELB", "UnhealthyHostCount", "LoadBalancer", aws_lb.public.arn_suffix, "TargetGroup", aws_lb_target_group.ecs_target_group.arn_suffix]
          ]
          period = 60
          stat   = "Maximum"
          view   = "timeSeries"
          region = var.aws_region
          yAxis = {
            left = {
              label = "Unhealthy Targets"
              min   = 0
            }
          }
        }
      },
      {
        type   = "metric"
        x      = 12
        y      = 9
        width  = 12
        height = 6
        properties = {
          title = "ALB Target 5xx Errors"
          metrics = [
            ["AWS/ApplicationELB", "HTTPCode_Target_5XX_Count", "LoadBalancer", aws_lb.public.arn_suffix]
          ]
          period = 60
          stat   = "Sum"
          view   = "timeSeries"
          region = var.aws_region
          yAxis = {
            left = {
              label = "5xx Errors"
              min   = 0
            }
          }
        }
      }
    ]
  })
}
