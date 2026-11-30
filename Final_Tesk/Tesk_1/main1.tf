resource "aws_sns_topic" "sns_topic" {
  name = "datacenter-sns-topic-t1q3"
}

resource "aws_instance" "datacenter-ec2-t1q3" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t3.micro"

  tags = {
    Name = "datacenter-ec2-t1q3"
  }
}

resource "aws_cloudwatch_metric_alarm" "datacenter-alarm" {
  alarm_name          = "datacenter-alarm-t1q3"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 90
  alarm_description   = "This metric monitors ec2 cpu utilization"
  alarm_actions       = [aws_sns_topic.sns_topic.arn]
}
