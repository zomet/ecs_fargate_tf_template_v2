resource "aws_wafv2_web_acl" "waf" {
  name        = "${var.project_name}-alb-waf"
  description = "WAF for ${var.project_name} ALB"
  scope       = "REGIONAL"

  default_action {
    allow {}
  }

  rule {
    name     = "block-explicit-requests-header"
    priority = 10
    action {
      block {}
    }
    statement {
      byte_match_statement {
        field_to_match {
          single_header {
            name = "x-waf-test"
          }
        }
        positional_constraint = "EXACTLY"
        search_string         = "block-me"
        text_transformation {
          priority = 0
          type     = "NONE"
        }
      }
    }
    visibility_config {
      cloudwatch_metrics_enabled = false
      metric_name                = "${var.project_name}-alb-waf-block-explicit-requests-header"
      sampled_requests_enabled   = false
    }
  }

  rule {
    name     = "aws-common-rule-set"
    priority = 20
    override_action {
      none {}
    }
    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"
      }
    }
    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "${var.environment}-alb-waf-aws-common-rule-set"
      sampled_requests_enabled   = false
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "${var.project_name}-alb-waf"
    sampled_requests_enabled   = false
  }
  tags = {
    Name        = "${var.project_name}-alb-waf"
    Environment = var.environment
  }
}

resource "aws_wafv2_web_acl_association" "waf_alb_association" {
  resource_arn = aws_lb.public.arn
  web_acl_arn  = aws_wafv2_web_acl.waf.arn
}
