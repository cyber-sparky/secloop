---
description: Write report.md + draft the Jira comment (approval gate)
---
1. Write report.md in the engagement dir:
   - Executive summary — 3 sentences: posture, top risks, severity counts
   - Scope & authorization (mirror scope.txt)
   - Methodology — phases executed, tools used
   - Findings — each: title, severity, CVSS v3.1 vector, description,
     evidence path, impact, remediation, CWE/OWASP reference
   - Retest plan
   - Engagement stats — findings by severity and status, phases executed,
     approximate tool-call count, wall time, coverage summary (tested vs
     skipped and why)
2. DRAFT the Jira comment (5-10 lines: findings, severities, evidence
   pointers, retest suggestion) and present it to the operator.
3. STOP. The comment is posted to Jira ONLY after the operator approves —
   then post it via the Atlassian MCP (or hand it back for manual pasting).
