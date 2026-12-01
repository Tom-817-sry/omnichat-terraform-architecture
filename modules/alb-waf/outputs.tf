output "alb_arn" {
  value = aws_lb.this.arn
}

output "https_listener_arn" {
  value = aws_lb_listener.https.arn
}

output "waf_web_acl_arn" {
  value = aws_wafv2_web_acl.this.arn
}
