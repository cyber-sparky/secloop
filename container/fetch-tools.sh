#!/bin/bash
# secloop — release-binary tools not packaged in Debian main.
# Fetches the LATEST release of each tool via the GitHub API, arch-aware
# (x86_64/amd64, aarch64/arm64). A failure WARNS and continues — check the
# build log; anything missing can be installed ad hoc inside the container
# (note it in the engagement log.md; permanent additions go in the Dockerfile).
set -u

ARCH=$(uname -m)
case "$ARCH" in
  x86_64)  A=amd64; TRIVY_ARCH=64bit ;;
  aarch64) A=arm64; TRIVY_ARCH=ARM64 ;;
  *) echo "WARN: unknown arch $ARCH — skipping release binaries"; exit 0 ;;
esac
GH_API="https://api.github.com"

latest_assets() {  # repo -> browser_download_url list of the latest release
  curl -fsSL "$GH_API/repos/$1/releases/latest" | jq -r '.assets[].browser_download_url'
}

fetch_into() {  # url dest  (handles .tar.gz and .zip)
  mkdir -p "$2"
  case "$1" in
    *.tar.gz) curl -fsSL "$1" | tar -xz -C "$2" ;;
    *.zip)    curl -fsSL "$1" -o /tmp/asset.zip && unzip -oq /tmp/asset.zip -d "$2" ;;
    *.jar)    curl -fsSL "$1" -o "$2/$(basename "$1")" ;;
    *)        echo "WARN: unknown asset type: $1"; return 1 ;;
  esac
}

grab() {  # repo asset_regex dest_dir tool_name
  local url
  url=$(latest_assets "$1" | grep -E "$2" | head -1)
  if [ -z "$url" ]; then echo "WARN: $1 — no asset matching '$2' (skipped)"; return 0; fi
  echo "fetch: $url"
  fetch_into "$url" "$3" || echo "WARN: $1 — extract failed (skipped)"
}

TOOLS=/opt/tools
mkdir -p "$TOOLS"

# --- OWASP ZAP — Crossplatform build (arch-independent, needs the JRE)
grab zaproxy/zaproxy "ZAP_[0-9.]+_Crossplatform\.zip$" "$TOOLS/zap"
ZAPSH=$(find "$TOOLS/zap" -name zap.sh -type f 2>/dev/null | head -1)
if [ -n "$ZAPSH" ]; then
  printf '#!/bin/sh\nexec %s "$@"\n' "$ZAPSH" > /usr/local/bin/zap.sh \
    && chmod +x /usr/local/bin/zap.sh
fi

# --- nuclei (projectdiscovery) — template-driven vuln scanner
grab projectdiscovery/nuclei "linux_${A}\.(tar\.gz|zip)$" "$TOOLS/nuclei"
ln -sf "$TOOLS/nuclei/nuclei" /usr/local/bin/nuclei 2>/dev/null || true

# --- ffuf (content discovery) — gobuster (apt) is the fallback
grab ffuf/ffuf "linux_${A}\.tar\.gz$" "$TOOLS/ffuf"
ln -sf "$TOOLS/ffuf/ffuf" /usr/local/bin/ffuf 2>/dev/null || true

# --- trivy (aqua) — fs/secret/container scanner
grab aquasecurity/trivy "Linux-${TRIVY_ARCH}\.tar\.gz$" "$TOOLS/trivy"
ln -sf "$TOOLS/trivy/trivy" /usr/local/bin/trivy 2>/dev/null || true

# --- jadx (skylot) — Java/Android decompiler (needs JRE, installed via apt)
grab skylot/jadx "^https://.+/jadx-[0-9.]+\.zip$" "$TOOLS/jadx"
for b in jadx jadx-gui; do
  [ -x "$TOOLS/jadx/bin/$b" ] && printf '#!/bin/sh\nexec %s/bin/%s "$@"\n' "$TOOLS/jadx" "$b" \
    > "/usr/local/bin/$b" && chmod +x "/usr/local/bin/$b"
done

# --- apktool (iBotPeaches) — APK decode/rebuild (needs JRE)
grab iBotPeaches/Apktool "apktool_[0-9.]+\.jar$" "$TOOLS/apktool"
JAR=$(ls "$TOOLS"/apktool/apktool_*.jar 2>/dev/null | head -1)
[ -n "$JAR" ] && printf '#!/bin/sh\nexec java -jar %s "$@"\n' "$JAR" \
  > /usr/local/bin/apktool && chmod +x /usr/local/bin/apktool

echo "--- release tools installed:"
for t in zap.sh nuclei ffuf trivy jadx apktool; do
  command -v "$t" >/dev/null 2>&1 && echo "  OK   $t" || echo "  MISS $t"
done
