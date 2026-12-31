FROM debian:trixie-slim

# SECLOOP — lean security-engineering console (NOT a Kali red-team box):
# unprivileged, ticket-driven SAST/DAST/mobile work for Claude Code.

ENV DEBIAN_FRONTEND=noninteractive
# pipx installs land their binaries directly on PATH
ENV PIPX_HOME=/opt/pipx PIPX_BIN_DIR=/usr/local/bin

# --- core runtime + tools packaged in Debian main -------------------------
RUN apt-get update && apt-get -y dist-upgrade \
 && apt-get install -y --no-install-recommends \
      ca-certificates curl git jq zip unzip tmux vim less file procps socat \
      openssh-client \
      python3 python3-pip \
      nmap sqlmap adb gitleaks gobuster \
      openjdk-21-jre-headless \
 && apt-get clean && rm -rf /var/lib/apt/lists/*
# Debian main has no zaproxy package (Kali-only) — ZAP comes via
# fetch-tools.sh (arch-independent Crossplatform zip). Java 21 covers
# ZAP + jadx + apktool.
# Unprivileged container: nmap is limited to TCP connect scans (-sT/-sV) —
# fine for DAST recon; SYN/UDP raw scans belong to the pentlab rig.

# --- Node 22 (NodeSource) — runtime for Claude Code -----------------------
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
 && apt-get install -y --no-install-recommends nodejs \
 && apt-get clean && rm -rf /var/lib/apt/lists/*
# If NodeSource lags behind a new Debian release, swap in a nodejs.org
# tarball under /usr/local — Claude Code needs Node >= 18.

# --- Python security tooling in isolated envs ------------------------------
RUN apt-get update \
 && apt-get install -y --no-install-recommends python3-venv \
 && apt-get clean && rm -rf /var/lib/apt/lists/* \
 && python3 -m venv /opt/pipx-bootstrap \
 && /opt/pipx-bootstrap/bin/pip install --quiet --upgrade pip pipx \
 && ln -sf /opt/pipx-bootstrap/bin/pipx /usr/local/bin/pipx \
 && pipx install semgrep bandit frida-tools mitmproxy mcp-atlassian
# pipx itself lives in /opt/pipx-bootstrap (venv) so it never fights Debian's
# system packages; tool venvs land in PIPX_HOME=/opt/pipx, binaries in
# /usr/local/bin (both set via ENV above).
#  semgrep/bandit   SAST battery
#  frida-tools      mobile instrumentation
#  mitmproxy        phone captures (mitm-start.sh)
#  mcp-atlassian    FALLBACK Jira MCP for Data Center (jira-mcp.sh)

# --- release-binary tools (nuclei, ffuf, trivy, jadx, apktool) -------------
COPY container/fetch-tools.sh /tmp/fetch-tools.sh
RUN chmod +x /tmp/fetch-tools.sh && /tmp/fetch-tools.sh && rm /tmp/fetch-tools.sh

# --- the agent runtime (auth = office Claude subscription, no API key) ----
RUN npm install -g @anthropic-ai/claude-code

COPY container/ /usr/local/bin/
RUN chmod +x /usr/local/bin/*.sh
COPY work-template/ /opt/template/

WORKDIR /root/work
CMD ["sleep", "infinity"]
