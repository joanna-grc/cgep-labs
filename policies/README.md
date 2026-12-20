# Compliance Policies (Rego)

Policy-as-Code checks that read a Terraform plan (`terraform show -json`) and
deny anything that violates a NIST SP 800-53 control. An empty deny set means compliant.
The control ID stays the same across clouds; each cloud gets its own rule because resource types differ.

| Policy file | Cloud | Control | Severity | What it requires | Remediation |
|---|---|---|---|---|---|
| `sc28_encryption.rego` | GCP | SC-28 Protection of Information at Rest | high | Every GCS bucket uses a customer-managed encryption key (CMEK). | Add an `encryption { default_kms_key_name = ... }` block referencing a `google_kms_crypto_key` you control. |
| `sc28_encryption_aws.rego` | AWS | SC-28 Protection of Information at Rest | high | Every S3 bucket has an `aws_s3_bucket_server_side_encryption_configuration` that references it. | Add an encryption configuration resource with `bucket = aws_s3_bucket.<name>.id`. |
| `ac3_no_public.rego` | GCP | AC-3 Access Enforcement | critical | Buckets enforce uniform access and public access prevention; no firewall opens ports 22 or 3389 to `0.0.0.0/0`. | Set `uniform_bucket_level_access = true` and `public_access_prevention = "enforced"`. For firewalls, narrow `source_ranges` or remove the rule. |
| `ac3_no_public_aws.rego` | AWS | AC-3 Access Enforcement | critical | Every S3 bucket has an `aws_s3_bucket_public_access_block` referencing it, with all four flags `true`. | Add a public access block with `block_public_acls`, `block_public_policy`, `ignore_public_acls`, `restrict_public_buckets` all `true`. |
| `cm6_required_tags.rego` | GCP | CM-6 Configuration Settings | medium | Taggable resources have labels `project`, `environment`, `managed_by`, `compliance_scope`. | Add the missing labels to the resource. |
| `cm6_required_tags_aws.rego` | AWS | CM-6 Configuration Settings | medium | Taggable resources have tags `Project`, `Environment`, `ManagedBy`, `ComplianceScope`. | Add the missing tags, or set them once with provider `default_tags`. |

## Run

```bash
opa test -v policies/                                          # unit tests for the GCP policies
bash scripts/policy-gate.sh --workspace <terraform folder>     # AWS gate: exit 0 = pass, 1 = blocked
```

Run AWS namespaces (`compliance.*_aws`) against AWS plans and GCP namespaces against GCP plans;
a policy run against the wrong cloud passes with zero coverage.
