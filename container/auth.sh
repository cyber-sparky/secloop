#!/bin/bash
# One-time Claude subscription auth INSIDE the container (alternative to the
# setup-token path in .env — use whichever works first, never both).
# Usage (from the repo dir on the Mac):
#   docker compose run --rm -p 54545:54545 secloop auth.sh
# 1) copy the printed URL into your Mac browser, sign in with the OFFICE
#    Claude account, approve
# 2) either the login completes directly, or a one-year token prints here
# 3) if a token printed: put it in .env as CLAUDE_CODE_OAUTH_TOKEN=... then
#    docker compose up -d
# socat bridges the OAuth localhost callback: the CLI may bind IPv6 ::1 only
# inside the container while the published port forwards over IPv4. If the
# CLI bound IPv4 itself, socat fails harmlessly and the direct path is used.
socat TCP4-LISTEN:54545,bind=0.0.0.0,fork,reuseaddr TCP:[::1]:54545 2>/dev/null &
SOCAT_PID=$!
claude setup-token
RC=$?
kill $SOCAT_PID 2>/dev/null
exit $RC
