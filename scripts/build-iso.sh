#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
if [[ $EUID -ne 0 ]]; then exec sudo -E "$0" "$@"; fi
missing=()
for cmd in lb xorriso mksquashfs; do command -v "$cmd" >/dev/null 2>&1 || missing+=("$cmd"); done
if (("${#missing[@]}" > 0)); then
  echo "Missing build tools: ${missing[*]}" >&2
  echo "Install live-build, xorriso and squashfs-tools first." >&2
  exit 1
fi
echo "==> Clean old live-build output"
lb clean --purge || true
echo "==> Configure Debian 13 / amd64"
lb config
echo "==> Build VEM OS hybrid ISO"
lb build
iso="$(find "$ROOT" -maxdepth 1 -type f -name '*.iso' -printf '%T@ %p\n' | sort -nr | head -n1 | cut -d' ' -f2-)"
[[ -n "$iso" && -s "$iso" ]] || { echo "No ISO generated" >&2; exit 1; }
sha256sum "$iso" > "$iso.sha256"
echo "ISO: $iso"
cat "$iso.sha256"
