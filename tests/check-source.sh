#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
fail() { echo "FAIL: $*" >&2; exit 1; }
for f in README.md auto/config config/package-lists/vem-base.list.chroot config/package-lists/vem-desktop.list.chroot config/includes.chroot/etc/xdg/labwc/autostart config/includes.chroot/etc/xdg/waybar/config.jsonc scripts/build-iso.sh; do
  [[ -s "$f" ]] || fail "missing or empty: $f"
done
bash -n scripts/build-iso.sh
sh -n auto/config
sh -n config/includes.chroot/usr/local/bin/vem-power
sh -n config/includes.chroot/usr/local/bin/vem-welcome
python3 - <<'PY'
import json
from pathlib import Path
json.loads(Path("config/includes.chroot/etc/xdg/waybar/config.jsonc").read_text())
for f in Path("config/package-lists").glob("*.list.chroot"):
    seen=set()
    for line in f.read_text().splitlines():
        line=line.strip()
        if line and not line.startswith("#"):
            if line in seen: raise SystemExit(f"duplicate package {line} in {f}")
            seen.add(line)
print("Waybar JSON and package lists: OK")
PY
if command -v shellcheck >/dev/null 2>&1; then
  shellcheck scripts/build-iso.sh tests/check-source.sh auto/config config/includes.chroot/usr/local/bin/vem-power config/includes.chroot/usr/local/bin/vem-welcome
else
  echo "shellcheck not installed; syntax checks completed"
fi
echo "VEM OS source validation: PASS"
