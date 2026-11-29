variable "KKE_SECRET_NAME" {
  type        = string
  description = "use for secret manager name"
  default     = "xfusion-app-secret"
}

variable "KKE_SECRET_VALUE" {
  type        = string
  description = "json secret data for db username and db password"
  default     = <<EOF
        {"db_user":"admin","db_pass":"supersecret"}
    EOF
}

variable "KKE_ROLE_NAME" {
  type        = string
  description = "use for iam role name"
  default     = "xfusion-app-role"
}

variable "KKE_POLICY_NAME" {
  type        = string
  description = "use for aim policy name"
  default     = "xfusion-app-policy"
}

#export TF_VAR_KKE_SECRET_VALUE="{'db_user':'admin','db_pass':'supersecret'}"
