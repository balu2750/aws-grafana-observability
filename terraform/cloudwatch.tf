resource "aws_cloudwatch_dashboard" "dashboard" {
  dashboard_name = "ec2-dashboard"

  dashboard_body = jsonencode({
    widgets = [
      {
        type = "metric"
        properties = {
          metrics = [
            ["AWS/EC2", "CPUUtilization", "InstanceId", "i-1234567890"]
          ]
          period = 300
          stat   = "Average"
          region = "ap-south-1"
          title  = "EC2 CPU Utilization"
        }
      }
    ]
  })
}
