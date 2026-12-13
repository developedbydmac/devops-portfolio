provider "aws" {
  region = "us-east-1"
  default_tags {
    tags = {
      Project     = "devops-portfolio"
      Environment = "prod"
      ManagedBy   = "terraform"
    }
  }
}

provider "aws" {
  alias  = "us_east_1"
  region = "us-east-1"
}

variable "domain_name" {
  type = string
}

variable "hosted_zone_id" {
  type = string
}

variable "bucket_name" {
  type = string
}

variable "alert_email" {
  type        = string
  description = "Where alarms go"
}

module "site" {
  source         = "../../modules/static-site"
  domain_name    = var.domain_name
  hosted_zone_id = var.hosted_zone_id
  bucket_name    = var.bucket_name
  providers = {
    aws           = aws
    aws.us_east_1 = aws.us_east_1
  }
}

# Uncomment on Dec 29 when you build the visitor counter.
# module "api" {
#   source         = "../../modules/visitor-api"
#   allowed_origin = "https://${var.domain_name}"
# }

# ---- Monitoring (Jan 1) ----
resource "aws_sns_topic" "alerts" {
  name = "portfolio-alerts"
}

resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

resource "aws_route53_health_check" "site" {
  fqdn              = var.domain_name
  port              = 443
  type              = "HTTPS"
  resource_path     = "/"
  failure_threshold = 3
  request_interval  = 30
}

resource "aws_cloudwatch_metric_alarm" "site_down" {
  alarm_name          = "portfolio-site-down"
  namespace           = "AWS/Route53"
  metric_name         = "HealthCheckStatus"
  dimensions          = { HealthCheckId = aws_route53_health_check.site.id }
  statistic           = "Minimum"
  period              = 60
  evaluation_periods  = 2
  threshold           = 1
  comparison_operator = "LessThanThreshold"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]
}

resource "aws_budgets_budget" "monthly" {
  name         = "portfolio-monthly"
  budget_type  = "COST"
  limit_amount = "10"
  limit_unit   = "USD"
  time_unit    = "MONTHLY"
  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 80
    threshold_type             = "PERCENTAGE"
    notification_type          = "FORECASTED"
    subscriber_email_addresses = [var.alert_email]
  }
}

output "bucket_name" {
  value = module.site.bucket_name
}

output "distribution_id" {
  value = module.site.distribution_id
}

output "site_url" {
  value = module.site.site_url
}
