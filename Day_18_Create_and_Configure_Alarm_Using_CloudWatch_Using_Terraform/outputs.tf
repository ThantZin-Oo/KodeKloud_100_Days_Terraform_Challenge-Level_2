output "KKE_instance_name" {
  value = aws_instance.nautilus-instance.tag["Name"]
}

output "KKE_alarm_name" {
  value = aws_cloudwatch_metric_alarm.nautilus-alarm.alarm_name
}