## Lab 4.4: Chain of custody

Every pull request's evidence is bundled, hashed, signed with Cosign (keyless, via GitHub OIDC) and stored in the Object Lock vault under `runs/<run_id>/`. The run used for this lab is recorded in `evidence/lab-4-4/receipt.json`.

| Property | What it means | Artifact that proves it | How to check |
|---|---|---|---|
| Authenticity | The evidence came from this repo's workflow | `<bundle>.sig.bundle` (Fulcio certificate tied to the GitHub OIDC identity) | `cosign verify-blob` in `scripts/verify-evidence.sh` prints `Verified OK` |
| Integrity | The evidence hasn't changed since it was produced | `<bundle>.sha256` and the `sha256` in `receipt.json` | The script recomputes SHA-256 and compares; the tamper test changed one line and the hash no longer matched |
| Timeliness | There's a trusted record of when it was produced | The Rekor transparency-log entry inside the `.sig.bundle` | Verified by `cosign verify-blob` |
| Preservation | It's still there, protected, when someone looks | Object Lock retention on the bundle in the vault (`version_id` in `receipt.json`) | The script checks `RetainUntilDate` is in the future; prints `CHAIN INTACT` |

Verify any run: `EVIDENCE_VAULT=<vault> bash scripts/verify-evidence.sh <run_id>`
