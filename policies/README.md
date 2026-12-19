# Compliance Policies (Rego)

Policy-as-Code checks that read a Terraform plan (`terraform show -json`) and
deny anything that violates a NIST SP 800-53 control. An empty deny set means compliant.

| Policy file | Control | Severity | What it requires | Remediation |
|---|---|---|---|---|
| `sc28_encryption.rego` | SC-28 Protection of Information at Rest | high | Every GCS bucket uses a customer-managed encryption key (CMEK). | Add an `encryption { default_kms_key_name = ... }` block referencing a `google_kms_crypto_key` you control. |
| `ac3_no_public.rego` | AC-3 Access Enforcement | critical | Buckets enforce uniform access and public access prevention; no firewall opens ports 22 or 3389 to `0.0.0.0/0`. | Set `uniform_bucket_level_access = true` and `public_access_prevention = "enforced"`. For firewalls, narrow `source_ranges` or remove the rule. |
| `cm6_required_tags.rego` | CM-6 Configuration Settings | medium | Every taggable resource has the labels `project`, `environment`, `managed_by`, `compliance_scope`. | Add the missing labels to the resource. |

## Run

```bash
opa test -v policies/                       # unit tests (passing and failing fixtures)
opa eval -d policies -i plan.json data.compliance.sc28.deny --format=pretty
```

Each policy checks both top-level resources and module-wrapped resources (`child_modules`).
