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

The traversal returned `Verified OK` (authentic and unchanged). The preservation check
reported `retention expired`: the vault's lab setting is a 1-day GOVERNANCE lock (Lab 2.5),
so this bundle's lock has lapsed. The capstone will point to a fresh bundle with retention
that covers the grading window.

Validation evidence: `evidence/lab-6-1/trestle-validate.txt`.
