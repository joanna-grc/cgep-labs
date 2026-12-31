# GCP security services baseline (Lab 5.4)

Identity-first, preventive controls for one project, deployed with Terraform.

| Control | File | NIST 800-53 | What it does |
|---|---|---|---|
| Org Policy `storage.uniformBucketLevelAccess` | `org_policy.tf` | CM-6 | Rejects buckets without uniform bucket-level access |
| Org Policy `iam.disableServiceAccountKeyCreation` | `org_policy.tf` | AC-2 | Rejects downloadable service account keys |
| Org Policy `compute.requireOsLogin` | `org_policy.tf` | AC-3 | Requires OS Login for VM access |
| Workload Identity Federation | `wif.tf` | AC-2 | GitHub Actions gets short-lived tokens, no stored key; trusts only `joanna-grc/cgep-labs` |
| Data Access audit logs (storage, cloudkms, iam) | `audit_logs.tf` | AU-2 | Records DATA_READ, DATA_WRITE and ADMIN_READ |

## Lesson: Data Access logs are off by default

GCP records Admin Activity logs automatically, but Data Access logs (who read or wrote
data) stay off until you turn them on per service. Leaving them off is one of the most
common GCP audit findings. This baseline enables them for storage, cloudkms and iam.

## Preventive vs detective

Org Policy refuses a bad action at the API, so there is nothing to remediate. The
key-creation test returned `FAILED_PRECONDITION` (`constraints/iam.disableServiceAccountKeyCreation`).
The Rego policies from Labs 3.3 and 3.4 are detective by comparison: they catch a bad plan.

## Evidence

- `evidence/lab-5-4/iam-policy.json`: Data Access log configuration (`auditConfigs`).
- `.github/workflows/gcp-wif-demo.yml`: authenticates through WIF, with no service account key in the repo.

Note: the guide's last step, `gcloud storage ls`, exits with an error when the project has
no buckets ("matched no objects"), even though WIF sign-in succeeded. The workflow adds
`gcloud auth list` to show the federated identity and lets `gcloud storage ls` report an
empty project instead of failing.
