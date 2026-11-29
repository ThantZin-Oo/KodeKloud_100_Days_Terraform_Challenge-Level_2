output "KKE_secret_name" {
  value = aws_secretsmanager_secret.xfusion-app-secret.name
}

output "KKE_role_name" {
  value = aws_iam_role.xfusion-app-role.name
}

output "KKE_policy_name" {
  value = aws_iam_role_policy.xfusion-app-policy.name
}