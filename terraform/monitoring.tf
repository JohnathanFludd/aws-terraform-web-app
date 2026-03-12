#Creating CloudWatch Alarm

resource "aws_cloudwatch_metric_alarm" "high_cpu_alarm" {

alarm_name = "high-cpu-utilization"
comparison_operator = "GreaterThanThreshold"
evaluation_periods = 2
metric_name = "CPUUtilization"

namespace = "AWS/EC2"
  period = 120
  statistic = "Average"
  threshold = 80

  alarm_description = "Triggers if CPU utilization exceeds 80%"

  dimensions = {
    InstanceId = aws_instance.web_server.id
  }

}