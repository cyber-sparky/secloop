#!/bin/bash
# Connect the OFFICIAL Atlassian remote MCP (OAuth, Jira/Confluence Cloud).
# Run inside the container:
#   docker compose exec secloop jira-connect.sh
#
# Flow: registers the server at project scope (/root/work/.mcp.json — persists
# in the mounted ./work dir), then starts the OAuth login. Port 54545 is
# published, so the browser callback on the Mac reaches the container
# automatically. If the flow hangs, re-run with:
#   jira-connect.sh --no-browser
# and paste the final localhost callback URL from the Mac browser's address
# bar back into the prompt (it shows an error page — the URL is still valid).
#
# Tokens persist in /root/.claude/.credentials.json (= ./claude/ on the Mac),
# surviving rebuilds. Verify inside a claude session with /mcp.
set -e
cd /root/work
claude mcp add --transport http --scope project atlassian https://mcp.atlassian.com/v2/mcp
if [ "${1:-}" = "--no-browser" ]; then
  claude mcp login atlassian --no-browser
else
  claude mcp login atlassian --callback-port "${MCP_OAUTH_CALLBACK_PORT:-54545}" \
    || claude mcp login atlassian --no-browser
fi
echo
echo "Atlassian MCP connected. In a claude session run /mcp to verify."
