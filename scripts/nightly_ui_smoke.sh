#!/usr/bin/env bash
set -euo pipefail

# Example local service ports to verify
PORTS=(8083 8675 8741 8742 8788 8861 8862 8888)
BROWSER_BIN="${BROWSER_BIN:-lean-browser}"
FAILED=0

for p in "${PORTS[@]}"; do
  code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 3 "http://127.0.0.1:${p}/" || echo "000")
  if [[ "$code" != "200" && "$code" != "302" ]]; then
    echo "[FAIL] 127.0.0.1:${p} HTTP ${code}"
    FAILED=1
    continue
  fi
  if command -v "$BROWSER_BIN" >/dev/null 2>&1; then
    if "$BROWSER_BIN" --fast "http://127.0.0.1:${p}/" >/dev/null 2>&1; then
      echo "[PASS] 127.0.0.1:${p} (HTTP ${code}, headless Chromium OK)"
    else
      echo "[FAIL] 127.0.0.1:${p} (HTTP ${code}, headless render failed)"
      FAILED=1
    fi
  else
    echo "[PASS] 127.0.0.1:${p} (HTTP ${code})"
  fi
done

exit "$FAILED"
