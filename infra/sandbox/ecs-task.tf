resource "aws_ecs_task_definition" "ecs_task_definition" {
  family                   = "${var.project_name}-${var.environment}-task-definition"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "256"
  memory                   = "512"
  task_role_arn            = aws_iam_role.ecs_task_role.arn
  execution_role_arn       = aws_iam_role.ecs_task_execution_role.arn
  volume {
    name = "app-tmp"
  }
  runtime_platform {
    operating_system_family = "LINUX"
    cpu_architecture        = "ARM64"
  }
  container_definitions = jsonencode([
    {
      name      = "api-container"
      image     = "${aws_ecr_repository.api.repository_url}@${var.api_image_digest}"
      essential = true
      portMappings = [
        {
          name          = "http"
          containerPort = 8080
          hostPort      = 8080
          protocol      = "tcp"
        }
      ]
      environment = [
        {
          name  = "ENVIRONMENT"
          value = var.environment
        },
        {
          name  = "JAVA_TOOL_OPTIONS"
          value = "-XX:-UsePerfData -XX:MaxRAMPercentage=75.0 -Djava.io.tmpdir=/app/tmp"
        }
      ]
      linuxParameters = {
        capabilities = {
          add  = []
          drop = ["ALL"]
        }
      }
      stopTimeout = 30
      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = aws_cloudwatch_log_group.ecs_logs.name
          "awslogs-region"        = var.aws_region
          "awslogs-stream-prefix" = "ecs"
        }
      }
      user                   = "10001:10001"
      readonlyRootFilesystem = true
      mountPoints = [
        {
          sourceVolume  = "app-tmp"
          containerPath = "/app/tmp"
          readOnly      = false
        }
      ]
      volumesFrom    = []
      systemControls = []
    }
  ])
  tags = {
    Name        = "${var.project_name}-${var.environment}-task-definition"
    Environment = var.environment
  }
}
