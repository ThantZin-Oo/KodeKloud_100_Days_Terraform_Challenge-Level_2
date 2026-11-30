resource "aws_iam_user" "iamuser_jim_t3q2" {
  name = var.KKE_USER_NAME
  provisioner "local-exec" {
    command = "echo 'KKE ${self.name} has been created successfully!' > /home/bob/terraform/t3q2/KKE_user_created.log"
  }
}