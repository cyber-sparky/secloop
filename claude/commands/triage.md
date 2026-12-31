---
description: Verification pass — confirm or kill every proposed finding
---
Go through EVERY row in findings.md with status proposed:

1. Re-run its PoC cleanly and reproducibly — safe validation by default
   (echo marker, version banner, boolean oracle). If the operator asked for
   depth ("exploit it fully", "dump the table"), verify at that depth — the
   operator's request is the authorization. The only pause points: DoS-like
   load, bulk real personal data, deleting/corrupting target data — one-line
   go-ahead for those.
2. Update the row: confirmed (PoC reproduced) or false-positive (keep the
   evidence, mark clearly, say why it failed).
3. Deduplicate: same root cause across endpoints = ONE finding with all
   locations listed, not five rows.
4. Anything you cannot re-run (environment gone, target changed) stays
   proposed — say so explicitly in the summary.

End with a count: X confirmed / Y false-positive / Z still proposed. Only
confirmed findings count in the report numbers; the rest go to the appendix.
