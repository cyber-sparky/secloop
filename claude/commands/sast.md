---
description: SAST phase — scanner battery + the semantic pass
---
Source: $ARGUMENTS (default: the :ro mount /mnt/src, else the engagement's
src/ — ask if neither exists). NEVER modify audited source.

1. Battery (JSON output into the engagement dir):
   - semgrep --config auto --json
   - bandit -r (Python) — skip with a note if not Python
   - gitleaks detect --source
   - trivy fs
2. THE SEMANTIC PASS — read the code yourself, hunting what scanners cannot
   see: object-level authorization (BOLA/IDOR: owner/tenant field checked on
   read but not write, IDs from the request trusted), mass assignment
   (role/isAdmin/tenant bindable), auth/session logic (expiry, revocation,
   MFA skip, reset flows), secret handling and crypto, injection sinks the
   scanners miss (ORM raw fragments, SSTI, path traversal), race conditions
   around authorization. Prioritize the areas the ticket says changed.
3. Every candidate -> findings.md row (status proposed) + evidence file with
   the exact code location and why it matters.

Post a compact summary and continue to the next phase unless the operator
says otherwise.
