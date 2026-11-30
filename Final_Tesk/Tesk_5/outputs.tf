output "kke_kinesis_stream_name" {
  value = aws_kinesis_stream.datacenter-kinesis-stream-t3q3.name
}

output "kke_kinesis_alarm_name" {
  value = aws_cloudwatch_metric_alarm.datacenter-kinesis-alarm-t3q3.alarm_name
}