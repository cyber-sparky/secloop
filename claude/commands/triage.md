---
description: Verification pass — confirm or kill every proposed finding
---
Go through EVERY row in findings.md with status proposed:

1. Re-run its PoC cleanly and reproducibly — safe validation only (echo
   marker, version banner, boolean oracle). NO destructive payloads, NO
   real-user credentials, NO bulk data access — proof is enough.
2. Update the row: confirmed (PoC reproduced) or false-positive (keep the
   evidence, mark clearly, say why it failed).
3. Deduplicate: same root cause across endpoints = ONE finding with all
   locations listed, not five rows.
4. Anything you cannot re-run (environment gone, target changed) stays
   proposed — say so explicitly in the summary.

End with a count: X confirmed / Y false-positive / Z still proposed. Only
confirmed findings count in the report numbers; the rest go to the appendix.
