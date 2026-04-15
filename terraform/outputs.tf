output "grafana_workspace_url" {
  value = aws_grafana_workspace.grafana.endpoint
}

output "sns_topic_arn" {
  value = aws_sns_topic.alerts.arn
}
