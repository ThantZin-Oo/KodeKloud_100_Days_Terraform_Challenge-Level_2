resource "aws_cloudformation_stack" "db_stack" {
  name = "devops-dynamodb-stack"
  parameters = {
    TableName = var.KKE_DYNAMODB_TABLE_NAME
  }

  template_body = local.cf_template_body
}
