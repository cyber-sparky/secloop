#!/bin/bash
# Start mitmproxy as the phone-capture proxy inside the container.
#   docker compose exec -d secloop mitm-start.sh <engagement>
# Captures land in /root/work/<engagement>/evidence/flows.mitm
# Phone setup: Wi-Fi proxy = <Mac-IP>:8080 — the Mac needs ONE pfctl rule
# (Colima ports are Mac-localhost-only; see README), CA cert from
# http://mitm.it (iPhone) — or adb reverse on Android, no rule needed.
# Note: port 8080 is published for this; run one capture proxy at a time.
ENG=${1:-practice}
DIR="/root/work/$ENG"
mkdir -p "$DIR/evidence"
pkill -f 'mitmdump' 2>/dev/null
sleep 1
echo "capturing to $DIR/evidence/flows.mitm on 0.0.0.0:8080"
exec mitmdump -w "$DIR/evidence/flows.mitm" --listen-host 0.0.0.0 --listen-port 8080 --set termlog_verbosity=warn
