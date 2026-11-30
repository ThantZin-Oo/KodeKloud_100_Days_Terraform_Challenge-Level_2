output "KKE_sns_topic_name" {
  value = aws_sns_topic.sns_topic.name
}

output "KKE_cloudwatch_alarm_name" {
  value = aws_cloudwatch_metric_alarm.xfusion-alarm.alarm_name
}