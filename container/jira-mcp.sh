#!/bin/bash
# FALLBACK Jira MCP: self-hosted mcp-atlassian (sooperset) over stdio, for
# Jira Data Center or offices where the hosted OAuth flow is blocked.
# 1) fill JIRA_URL / JIRA_USERNAME / JIRA_API_TOKEN (Cloud) or
#    JIRA_PERSONAL_TOKEN (Data Center) in .env
# 2) register (run inside the container):
#      claude mcp add-json jira '{"command":"/usr/local/bin/jira-mcp.sh"}' --scope project
set -a
. /root/.env 2>/dev/null || true
set +a
exec /opt/pipx/venvs/mcp-atlassian/bin/mcp-atlassian
