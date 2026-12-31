---
description: Pull a Jira ticket and open an engagement (scope gate)
---
Read ticket $ARGUMENTS — via the Atlassian MCP if connected (issue key like
JIRA-452), else from the ticket file the operator dropped in tickets/.

Extract: (a) what is under test / what changed, (b) exact targets (staging
URLs, repo paths, APK/IPA files), (c) constraints and deadline.

Then:
1. Create the engagement directory from /opt/template (short name derived
   from the ticket, e.g. jira-452-payments), copy the ticket text into
   tickets/ inside it.
2. Draft scope.txt from the template, filling every field the ticket answers.
3. Present: the scope in 2-3 sentences, open questions for the operator, and
   your phase plan (/sast /dast /mobile as applicable).
4. STOP and wait for scope confirmation. No testing before the operator
   confirms scope.txt — a ticket is a work order, not a scope.
