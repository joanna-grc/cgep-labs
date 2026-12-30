# terraform/baselines/aws/variables.tf
variable "aws_region" {
  type    = string
  default = "us-east-1"
}

# Free plan accounts can't use Security Hub (SubscriptionRequiredException).
# Off by default; turn on after upgrading: terraform apply -var enable_security_hub=true
variable "enable_security_hub" {
  type    = bool
  default = false
}
