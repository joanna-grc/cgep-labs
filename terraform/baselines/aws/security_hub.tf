# terraform/baselines/aws/security_hub.tf
resource "aws_securityhub_account" "this" {
  count = var.enable_security_hub ? 1 : 0

  # Subscribe only to the two standards below. The provider default (true)
  # also auto-enables FSBP and CIS, and changing it later replaces the hub.
  enable_default_standards = false
}

# Standards wait for the Config recorder: subscribing before it is recording
# leaves a standard INCOMPLETE (NO_AVAILABLE_CONFIGURATION_RECORDER).
# New hubs can take longer than the provider's 3-minute default to finish.
resource "aws_securityhub_standards_subscription" "nist_800_53" {
  count         = var.enable_security_hub ? 1 : 0
  standards_arn = "arn:aws:securityhub:${var.aws_region}::standards/nist-800-53/v/5.0.0"
  depends_on    = [aws_securityhub_account.this, aws_config_configuration_recorder_status.this]

  timeouts {
    create = "15m"
  }
}

resource "aws_securityhub_standards_subscription" "fsbp" {
  count         = var.enable_security_hub ? 1 : 0
  standards_arn = "arn:aws:securityhub:${var.aws_region}::standards/aws-foundational-security-best-practices/v/1.0.0"
  depends_on    = [aws_securityhub_account.this, aws_config_configuration_recorder_status.this]

  timeouts {
    create = "15m"
  }
}
