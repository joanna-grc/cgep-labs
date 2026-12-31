# OSCAL (Lab 6.1)

Machine-readable description of what the labs built, validated with compliance-trestle
(v5.2.2). Authoring happens in `.trestle-work/` (gitignored); the finished files live here.

| File | OSCAL model | Describes |
|---|---|---|
| `components/compliant-s3.json` | Component Definition | The Lab 2.3 module at `terraform/primitives/compliant-s3` |
| `profiles/cge-p-minimum.json` | Profile | The NIST 800-53 Rev 5 controls claimed: sc-28, ac-3, au-3, cm-6 |

## Controls and the code that enforces them

| Control | Terraform resource |
|---|---|
| sc-28 | `aws_s3_bucket_server_side_encryption_configuration.primary` |
| ac-3 | `aws_s3_bucket_public_access_block.primary` |
| au-3 | `aws_s3_bucket_logging.primary` |
| cm-6 | `provider.aws.default_tags` |

## Where the evidence lives

Each control's `links[rel=evidence]` points to the signed Lab 4.4 pipeline bundle in the
Lab 2.5 vault:
`s3://cgep-lab-grc-evidence-vault-a46f1536/runs/50661590456/evidence-50661590456-7529810c17e51b0eca7fc66048bbe415fab8eada.tar.gz`

Verify it with: `EVIDENCE_VAULT=<vault> bash scripts/verify-evidence.sh 50661590456`

The bundle is held under a GOVERNANCE Object Lock until 2027-06-30 so it stays protected
through grading (the vault's lab default is 1 day; the lock on this bundle was extended).
The traversal returned `CHAIN INTACT`: authentic, unchanged, time-stamped and preserved.

Evidence: `evidence/lab-6-1/trestle-validate.txt` (validation) and
`evidence/lab-6-1/traversal.txt` (dated `CHAIN INTACT` result).
