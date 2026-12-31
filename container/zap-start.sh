#!/bin/bash
# OWASP ZAP as a headless daemon the agent drives over REST.
#   docker compose exec -d secloop zap-start.sh
# API (from inside the container): http://127.0.0.1:8090
#   header: X-ZAP-API-KEY: secloop
# The proxy listener is loopback-only: DAST happens via the REST API, not by
# pointing a browser at it. Phone captures use mitm-start.sh instead.
KEY=${ZAP_API_KEY:-secloop}
BIN="$(command -v zap.sh || command -v zaproxy)"
[ -z "$BIN" ] && { echo "zaproxy not installed"; exit 1; }
exec "$BIN" -daemon -port 8090 -host 127.0.0.1 -config api.key="$KEY"
