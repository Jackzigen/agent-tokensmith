#!/usr/bin/env bash
# pr-gate detector: does this repo have traps that will bite your PR?
# Usage: ./detect-gates.sh [repo-root]   (default: current directory)
# Exit codes: 0 = scan completed, 2 = could not start (bad directory)
set -uo pipefail

ROOT="${1:-.}"
cd -- "$ROOT" 2>/dev/null || { echo "cannot cd into '$ROOT'" >&2; exit 2; }

echo "== hook chains =="
if [ -d .husky ]; then
  for f in .husky/*; do
    [ -f "$f" ] && case "$(basename "$f")" in _) ;; *) echo "  husky: $(basename "$f")";; esac
  done
fi
for f in .lintstagedrc .lintstagedrc.json .lintstagedrc.yaml .lintstagedrc.js; do
  [ -f "$f" ] && echo "  $f"
done
[ -f package.json ] && grep -E '"(lint-staged|husky)"' package.json | sed 's/^/  package.json: /'
if [ -f Makefile ]; then
  grep -nE '^(ci|check|lint|test)[a-zA-Z0-9_-]*:' Makefile | head -8 | sed 's/^/  make: /'
fi
if [ -f package.json ]; then
  grep -E '"(check|test|lint)[a-zA-Z0-9:_-]*"[[:space:]]*:' package.json | head -8 | sed 's/^/  npm: /'
fi

echo
echo "== parity / golden fixture cascade risk =="
find . -path ./node_modules -prune -o -path '*/node_modules' -prune -o \
     -path ./.git -prune -o -path '*/dist' -prune -o -path '*/build' -prune -o \
     -type d \( -name "fixtures" -o -name "__snapshots__" -o -name "golden*" \) -print 2>/dev/null | head -5
# Only scan version-controlled files, and only code/test files — README/docs mentions
# of "parity" are documentation, not cascade risk.
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git ls-files '*.py' '*.ts' '*.js' '*.go' '*.rs' '*.swift' \
    | xargs grep -ln "regenerate the fixture\|parity fixture" 2>/dev/null | head -5 \
    | sed 's/^/  code mention: /'
else
  echo "  (not a git work tree; skipping code-file scan)"
fi
echo "  ^ if your change alters parser/gate BEHAVIOR, code mentions above likely need the same change"

echo
echo "== load-sensitive flaky candidates (hard timeouts; Python/TypeScript only) =="
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git ls-files '*.py' '*.ts' \
    | xargs grep -ln "" 2>/dev/null >/dev/null
  git grep -nE "(TIMEOUT *= *[0-9]+|timeout\([0-9]{3,5}\))" -- '*.py' '*.ts' ':!*node_modules*' 2>/dev/null | head -8 | sed 's/^/  /'
else
  grep -rnE "(TIMEOUT *= *[0-9]+|timeout\([0-9]{3,5}\))" tests/ test/ 2>/dev/null | head -8 | sed 's/^/  /'
fi
echo "  ^ partial coverage (Python/TypeScript); hard-timeout tests fail under load — isolate before blaming your change"

echo
echo "== concurrent-agent hygiene (full status, not truncated) =="
git status --short 2>/dev/null
git branch --show-current 2>/dev/null | sed 's/^/  branch: /'
echo "  ^ leftover files or a foreign branch will ride into your PR silently"
echo "  ^ isolation beats observation: give every writing agent its own git worktree"
