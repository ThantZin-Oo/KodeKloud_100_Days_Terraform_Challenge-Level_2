output "KKE_instance_name" {
  value = aws_instance.datacenter-ec2.tag["Name"]
}

output "KKE_alarm_name" {
  value = aws_cloudwatch_metric_alarm.datacenter-alarm.alarm_name
}