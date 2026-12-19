#!/usr/bin/env bash
# tokensmith preflight — the unified entry point (collision-guard + pr-gate in one run).
# Usage:
#   ./preflight.sh OWNER REPO ISSUE_NUMBER [SYMBOLS...]   # remote: collision check
#   ./preflight.sh --local [repo-root]                    # local: gate detection
# Exit codes mirror the sub-checks: 0 clean, 1 collision candidates found,
# 2 incomplete/failed (unverified).
set -uo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

LOG_DIR="${TOKENSMITH_LOG_DIR:-$HOME/.tokensmith}"
mkdir -p "$LOG_DIR"
LOG="$LOG_DIR/preflight.log"
TS="$(date +%Y-%m-%dT%H:%M:%S)"

if [ "${1:-}" = "--local" ]; then
  echo "[$TS] gate-scan ${2:-.}" >> "$LOG"
  bash "$HERE/detect-gates.sh" "${2:-.}"
  rc=$?
  echo "[$TS] gate-scan exit=$rc" >> "$LOG"
  exit $rc
fi

[ $# -ge 3 ] || { echo "usage: preflight.sh OWNER REPO ISSUE_NUMBER [SYMBOLS...] | preflight.sh --local [root]" >&2; exit 2; }

echo "[$TS] collision $1/$2#$3" >> "$LOG"
bash "$HERE/check-collision.sh" "$@"
rc=$?
echo "[$TS] collision exit=$rc" >> "$LOG"

echo
echo "PREFLIGHT SUMMARY"
echo "-----------------"
case $rc in
  0) echo "No automated collision signal. Re-run against fresh state right before submitting — then human-review the diff. You are responsible for what lands." ;;
  1) echo "COLLISION CANDIDATES FOUND. Do not start implementation: read the linked PRs, or pick a different target." ;;
  2) echo "CHECK INCOMPLETE. Results are unverified — inspect manually before deciding." ;;
esac
echo "Check history: $LOG"
exit $rc
