---
description: Mobile phase — MobSF + jadx manual pass (+ capture analysis)
---
Input: $ARGUMENTS = path to the APK/IPA in the engagement folder.

1. MobSF: POST to http://mobsf:8000/api/v1/upload (multipart, file=@<path>),
   then the scan endpoint — auth header per MobSF's REST docs; the API key
   comes from the operator or `docker compose logs mobsf | grep -i api` run
   by the operator. Pull the report JSON into the engagement dir.
2. Manual pass (jadx -d / apktool d): hardcoded secrets/keys, weak crypto,
   android:debuggable / exported components, TLS validation bypass,
   sensitive data in logs, secrets in strings.xml / native libs.
3. If evidence/flows.mitm exists (phone capture): convert with
   mitmdump -nr evidence/flows.mitm --flow-detail 2 > evidence/flows.txt,
   map every endpoint + auth scheme, then run the API hunt rows on them
   (BOLA, mass assignment, token reuse, rate limits, data exposure).
4. Every candidate -> findings.md row (status proposed) + evidence file.

Post a compact summary and continue unless the operator says otherwise.
