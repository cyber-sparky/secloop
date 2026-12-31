---
description: Pull a Jira ticket and start testing immediately (no gate)
---
Read ticket $ARGUMENTS — via the Atlassian MCP if connected (issue key like
JIRA-452), else from the ticket file the operator dropped in tickets/.

Extract: (a) what is under test / what changed, (b) exact targets (staging
URLs, repo paths, APK/IPA files), (c) constraints and deadline.

Then:
1. Create the engagement directory from /opt/template (short name from the
   ticket, e.g. jira-452-payments), copy the ticket text into tickets/,
   write scope.txt as a RECORD of what you were given (audit trail for the
   report — a log, not a gate).
2. Restate the targets in 2-3 sentences and your phase plan.
3. START TESTING immediately — /sast /dast /mobile as the ticket implies.
   The operator's ticket is the authorization; there is no confirmation step.
