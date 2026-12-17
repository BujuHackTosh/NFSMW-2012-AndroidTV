#!/usr/bin/env bash
set -euo pipefail
ACTION="${1:-}"
case "$ACTION" in
  pull)
    adb logcat -d -v threadtime > "nfsmw-log-$(date +%Y%m%d-%H%M%S).txt"
    ;;
  clear)
    adb logcat -c
    ;;
  *)
    echo "Usage: $0 pull|clear" >&2
    exit 2
    ;;
esac
