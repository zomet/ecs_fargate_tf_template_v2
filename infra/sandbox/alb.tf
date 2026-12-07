resource "aws_security_group" "alb_sg" {
  name_prefix = "${var.project_name}-${var.environment}-alb-"
  description = "Security group for the public ALB"
  vpc_id      = aws_vpc.main.id
  tags = {
    Name = "${var.project_name}-${var.environment}-alb-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "alb_sg_http" {
  description       = "Allow HTTP traffic from the admin IPv4 CIDR"
  security_group_id = aws_security_group.alb_sg.id
  cidr_ipv4         = var.admin_ipv4_cidr
  ip_protocol       = "tcp"
  from_port         = 80
  to_port           = 80
  tags = {
    Name = "${var.project_name}-${var.environment}-alb-sg-http"
  }
}

resource "aws_lb" "public" {
  name_prefix                = "demo-"
  internal                   = false
  load_balancer_type         = "application"
  ip_address_type            = "ipv4"
  security_groups            = [aws_security_group.alb_sg.id]
  subnets                    = [for subnet in aws_subnet.public : subnet.id]
  enable_deletion_protection = false
  drop_invalid_header_fields = true
  enable_waf_fail_open       = false
  depends_on                 = [aws_route.public_internet, aws_route_table_association.public]
  tags = {
    Name = "${var.project_name}-${var.environment}-alb"
  }
}

resource "aws_lb_listener" "public_http" {
  load_balancer_arn = aws_lb.public.arn
  port              = 80
  protocol          = "HTTP"
  default_action {
    type = "fixed-response"
    fixed_response {
      content_type = "text/plain"
      message_body = "ALB is up and running, but no target group is configured yet."
      status_code  = "200"
    }
  }
}