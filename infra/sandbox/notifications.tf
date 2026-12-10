resource "aws_sns_topic" "alert_topic" {
  name = "${var.project_name}-${var.environment}-alert-topic"
  tags = {
    Name        = "${var.project_name}-${var.environment}-alert-topic"
    Environment = var.environment
  }
}

resource "aws_sns_topic_subscription" "alert_email_subscription" {
  topic_arn = aws_sns_topic.alert_topic.arn
  protocol  = "email"
  endpoint  = var.alert_email
}
