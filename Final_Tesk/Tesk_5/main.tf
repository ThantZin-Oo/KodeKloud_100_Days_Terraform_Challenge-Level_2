resource "aws_kinesis_stream" "datacenter-kinesis-stream-t3q3" {
  name             = "datacenter-kinesis-stream-t3q3"
  shard_count      = 1
  retention_period = 48

  shard_level_metrics = [
    "IncomingBytes",
    "IncomingRecords",
    "WriteProvisionedThroughputExceeded",
    "ReadProvisionedThroughputExceeded",
  ]

  stream_mode_details {
    stream_mode = "PROVISIONED"
  }
}

resource "aws_cloudwatch_metric_alarm" "datacenter-kinesis-alarm-t3q3" {
  alarm_name                = "datacenter-kinesis-alarm-t3q3"
  comparison_operator       = "GreaterThanThreshold"
  evaluation_periods        = 1
  metric_name               = "WriteProvisionedThroughputExceeded"
  namespace                 = "AWS/Kinesis"
  period                    = 60
  statistic                 = "Sum"
  threshold                 = 1
  alarm_description         = "Triggers when write provisioned throughput is exceeded for xfusion-kinesis-stream"
  insufficient_data_actions = []

  dimensions = {
    StreamName = aws_kinesis_stream.datacenter-kinesis-stream-t3q3.name
  }
}