#!/usr/bin/env bash
# Cross-reference sweep for collision-guard: has anyone referenced this issue?
# Usage: ./check-collision.sh OWNER REPO ISSUE_NUMBER
# Requires: gh (GitHub CLI) or curl + GITHUB_TOKEN
set -euo pipefail

OWNER="${1:?usage: check-collision.sh OWNER REPO ISSUE_NUMBER}"
REPO="${2:?usage: check-collision.sh OWNER REPO ISSUE_NUMBER}"
NUM="${3:?usage: check-collision.sh OWNER REPO ISSUE_NUMBER}"

api() {
  if command -v gh >/dev/null; then
    gh api "$1"
  else
    curl -sS -H "Authorization: Bearer ${GITHUB_TOKEN:?set GITHUB_TOKEN}" \
      -H "Accept: application/vnd.github+json" "$1"
  fi
}

echo "== timeline cross-references on #$NUM =="
api "/repos/$OWNER/$REPO/issues/$NUM/timeline?per_page=100" \
  | jq -r '.[] | select(.event == "cross-referenced" or .event == "connected" or .event == "referenced")
      | "\(.event): #\(.source.issue.number // "?") [\(.source.issue.state // "?")] \(.source.issue.title // "") (by \(.source.issue.user.login // "?"))"' \
  | sort -u

echo
echo "== same-symbol open PR search =="
read -rp "Key symbols from the issue (space-separated): " SYMBOLS
for s in $SYMBOLS; do
  echo "-- $s --"
  api "/search/issues?q=$(python3 -c "import urllib.parse,sys;print(urllib.parse.quote(sys.argv[1]))" "repo:$OWNER/$REPO is:pr is:open $s")" \
    | jq -r '.items[] | "#\(.number) \(.title) (by \(.user.login))"'
done

echo
echo "VERDICT: if any cross-reference points at an OPEN PR, or any search hit has the"
echo "same root cause, the target is taken — skip and record it on your blacklist."
