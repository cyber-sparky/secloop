---
description: DAST phase — ZAP scan + manual verification
---
Target: $ARGUMENTS (MUST match scope.txt — restate it and stop if it
doesn't). No testing before scope.txt is confirmed.

1. Ensure ZAP is up: run zap-start.sh, wait a few seconds, verify via
   curl -s -H "X-ZAP-API-KEY: secloop" "http://127.0.0.1:8090/JSON/core/view/version/"
2. Spider: /JSON/spider/action/scan/?url=<target>, poll
   /JSON/spider/view/status/ until 100, then pull the discovered URLs.
3. Active scan: /JSON/ascan/action/scan/?url=<target>, poll
   /JSON/ascan/view/status/, then /JSON/core/view/alerts/ for results.
4. Add nuclei (-severity medium,high,critical) and content discovery
   (ffuf/gobuster, threads <= 10) if useful for the target.
5. MANUAL VERIFICATION — every medium+ alert must be reproduced with a safe
   request (curl) before filing; scanner noise is the enemy. For API
   targets: replay captured requests with object IDs swapped (BOLA), tamper
   role/tenant fields (mass assignment), test token reuse and rate limits.
6. Every candidate -> findings.md row (status proposed) + evidence file
   (exact request, response, timestamp).

Rate limits: threads <= 10, one active scan at a time. Post a compact
summary and continue unless the operator says otherwise.
