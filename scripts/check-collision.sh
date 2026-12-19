#!/usr/bin/env bash
# Cross-reference sweep for collision-guard: has anyone referenced this issue?
# Usage: ./check-collision.sh OWNER REPO ISSUE_NUMBER [SYMBOLS...]
# Exit codes: 0 = no collision found, 1 = collision candidates found,
#             2 = check incomplete or failed (treat results as unverified)
# Requires: gh, or curl+jq+python3 with GITHUB_TOKEN set
set -uo pipefail

OWNER="${1:?usage: check-collision.sh OWNER REPO ISSUE_NUMBER [SYMBOLS...]}" || exit 2
REPO="${2:?usage: check-collision.sh OWNER REPO ISSUE_NUMBER [SYMBOLS...]}" || exit 2
NUM="${3:?usage: check-collision.sh OWNER REPO ISSUE_NUMBER [SYMBOLS...]}" || exit 2
shift 3
SYMBOLS=("$@")

if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
  api() { gh api "$1"; }
elif [ -n "${GITHUB_TOKEN:-}" ]; then
  api() {
    curl -sfS -H "Authorization: Bearer $GITHUB_TOKEN" \
      -H "Accept: application/vnd.github+json" \
      "https://api.github.com$1"
  }
else
  echo "need gh (authenticated) or GITHUB_TOKEN" >&2
  exit 2
fi

incomplete=0
collisions=0

echo "== issue metadata: assignees =="
META=$(api "/repos/$OWNER/$REPO/issues/$NUM" 2>/dev/null) || { echo "issue fetch failed"; exit 2; }
echo "$META" | jq -r 'if (.assignees | length) > 0 then "  ASSIGNED: " + ([.assignees[].login] | join(", ")) + " — treat as claimed" else "  unassigned" end'
if echo "$META" | jq -e '(.assignees | length) > 0' >/dev/null; then
  collisions=$((collisions + 1))
fi

echo
echo "== latest comments (look for claim statements) =="
echo "$META" | jq -r '."comments"' | {
  read -r n
  [ "$n" -gt 0 ] && echo "  $n comments — review for 'I'm taking this' statements" || echo "  no comments"
}

echo
echo "== timeline cross-references (all pages; PRs flagged separately from issues) =="
PAGE=1
while :; do
  BATCH=$(api "/repos/$OWNER/$REPO/issues/$NUM/timeline?per_page=100&page=$PAGE" 2>/dev/null) || { echo "timeline fetch failed"; incomplete=1; break; }
  COUNT=$(echo "$BATCH" | jq 'length')
  [ "$COUNT" -eq 0 ] && break
  while IFS= read -r line; do
    echo "$line"
    if echo "$line" | grep -q "UNVERIFIABLE"; then
      incomplete=1
    fi
    if echo "$line" | grep -q "PR #.*\[open\]"; then
      echo "    ^ COLLISION CANDIDATE"
      collisions=$((collisions + 1))
    fi
  done < <(echo "$BATCH" | jq -r '.[] | select(.event == "cross-referenced" or .event == "connected")
    | .source.issue as $i
    | if $i == null then "  UNVERIFIABLE \(.event) — inspect manually"
      elif $i.pull_request != null then "  PR #\($i.number) [\($i.state)] \($i.title // "") (by \($i.user.login))"
      else "  issue #\($i.number) [\($i.state)] \($i.title // "") (by \($i.user.login))" end')
  [ "$COUNT" -lt 100 ] && break
  PAGE=$((PAGE + 1))
done

echo
echo "== same-symbol open PR search =="
if [ "${#SYMBOLS[@]}" -eq 0 ]; then
  echo "  (no symbols passed; pass them as extra arguments for a semantic check)"
else
  ENC=$(python3 - "$*" <<'PY'
import sys, urllib.parse
print(urllib.parse.quote(" ".join(sys.argv[1:]))
)
PY
)
  PAGE=1
  while :; do
    BATCH=$(api "/search/issues?q=repo:$OWNER/$REPO+is:pr+is:open+$(python3 -c "
import sys, urllib.parse
print(urllib.parse.quote(' '.join(sys.argv[1:])))" "${SYMBOLS[@]}")&per_page=30&page=$PAGE" 2>/dev/null) \
      || { echo "search failed"; incomplete=1; break; }
    TOTAL=$(echo "$BATCH" | jq -r '.total_count // 0')
    echo "$BATCH" | jq -r '.items[]? | "  #\(.number) \(.title) (by \(.user.login))"'
    INCOMPLETE=$(echo "$BATCH" | jq -r '.incomplete_results // false')
    [ "$INCOMPLETE" = "true" ] && { echo "  search results INCOMPLETE — widen symbols manually"; incomplete=1; }
    [ "$TOTAL" -gt $((PAGE * 30)) ] && PAGE=$((PAGE + 1)) || break
  done
  echo "  note: search covers titles/bodies/comments, not code diffs — grep the diffs of nearby PRs manually"
fi

echo
if [ "$incomplete" -eq 1 ]; then
  echo "RESULT: check incomplete — treat everything above as unverified and inspect manually."
  exit 2
fi
echo "RESULT: automated checks done. Human judgement still required — the script"
echo "cannot read intent. Exit 0 means no AUTOMATED collision signal, not proof."
exit $(( collisions > 0 ? 1 : (incomplete > 0 ? 2 : 0) ))
