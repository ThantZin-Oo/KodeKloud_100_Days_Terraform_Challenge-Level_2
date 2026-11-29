# Add your code below

resource "aws_secretsmanager_secret" "xfusion-app-secret" {
  name = var.KKE_SECRET_NAME
}

resource "aws_secretsmanager_secret_version" "xfusion-app-secret-version" {
  secret_id     = aws_secretsmanager_secret.xfusion-app-secret.id
  secret_string = var.KKE_SECRET_VALUE
}

data "aws_iam_policy_document" "assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "xfusion-app-role" {
  name               = var.KKE_ROLE_NAME
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
}

data "aws_iam_policy_document" "policy" {
  statement {
    effect    = "Allow"
    actions   = ["secretsmanager:GetSecretValue"]
    resources = [aws_secretsmanager_secret.xfusion-app-secret.arn]
  }
}

resource "aws_iam_role_policy" "xfusion-app-policy" {
  name   = var.KKE_POLICY_NAME
  role   = aws_iam_role.xfusion-app-role.id
  policy = data.aws_iam_policy_document.policy.json
}