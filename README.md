# secloop

**Jira-driven security console: Claude Code as your security analyst, wired into your ticket queue, running entirely inside Docker.**

Ticket in → SAST / DAST / mobile phases → evidence, report, and a Jira comment
draft. One loop, no context switching, no security tools on the host.

## Why

- claude.ai chat refuses security work; Claude Code with the right context
  doesn't. secloop packages that context: a playbook, a toolchain, and a
  Jira connection.
- Scanners catch `sql("...")`. The semantic pass catches `tenant_id` checked
  on read but not on write. That second class of bug is what this rig is for.
- Everything runs in one unprivileged Debian container (+ a MobSF sidecar).
  Nothing touches the host except bind mounts you define.

## What's in the loop

| Command | What the agent does |
|---|---|
| `/intake JIRA-452` | Pulls the ticket via the Atlassian MCP, records targets, starts testing |
| `/sast` | semgrep / bandit / gitleaks / trivy battery + semantic code review |
| `/dast https://…` | Headless ZAP over REST + nuclei + manual verification of every alert |
| `/mobile app.apk` | MobSF REST + jadx / apktool manual pass |
| `/triage` | Verification pass: proposed → confirmed / false-positive |
| `/report` | report.md + a Jira comment draft, posted only after you approve |

**Operator authority**: a target you give (prompt or ticket) is authorized by
definition — no scope ceremony. Non-destructive technique by default; it
escalates when you ask. It pauses only for DoS-like load, bulk personal data,
and destructive writes.

## Quick start

```bash
git clone https://github.com/cyber-sparky/secloop && cd secloop
cp .env.example .env      # then: claude setup-token -> paste token into .env
colima start --cpu 4 --memory 8 --vm-type vz --vz-rosetta   # or any Docker host
docker compose build
docker compose up -d
docker compose exec secloop claude           # one-time onboarding
docker compose exec secloop jira-connect.sh  # Atlassian OAuth, ~2 min
```

Practice target included: `docker compose --profile practice up -d` starts
Juice Shop — tell the agent `/dast http://juice-shop:3000` and watch it work.

Full manual, mobile testing, phone captures, troubleshooting: [README.txt](README.txt).

## Responsible use

For authorized security testing. The agent runs on operator authority — you
are the fence: point it at systems you are authorized to test.

## License

MIT — see [LICENSE](LICENSE).
