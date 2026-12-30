# AWS security services baseline (Lab 5.2)

Account-level services that keep producing evidence continuously, deployed with Terraform.

| Service | File | NIST 800-53 controls | Status |
|---|---|---|---|
| CloudTrail (multi-region, management events, log-file validation) | `cloudtrail.tf` | AU-2, AU-12, AU-10 | Deployed |
| Security Hub (NIST 800-53 Rev 5 + AWS FSBP standards) | `security_hub.tf` | RA-5, SI-4 | Deployed |
| AWS Config (configuration recorder + delivery channel) | `config.tf` | CM-2, CM-6, CM-8 | Deployed (Security Hub needs it to evaluate controls) |

Security Hub and Config share one switch, `enable_security_hub` (default `false`), so the
baseline still plans cleanly on an account that can't run them. Deploy everything with:

```bash
terraform apply -var enable_security_hub=true
```

## Evidence

- `evidence/lab-5-2/cloudtrail-status.json`: trail configuration and logging status (`IsLogging: true`).
- `evidence/lab-5-2/security-hub-findings.json`: findings from the enabled standards.

## Teardown

Lab resources are destroyed the same day to avoid ongoing charges:

```bash
terraform destroy -var enable_security_hub=true
```

Note: the AWS account ID in the evidence files was replaced with `ACCOUNT_ID` before
committing to this public repo. No other content was changed.
`evidence/lab-5-2/securityhub-standards.json` shows both standards as `READY`.
