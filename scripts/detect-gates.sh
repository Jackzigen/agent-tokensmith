#!/usr/bin/env bash
# pr-gate detector: does this repo have traps that will bite your PR?
# Usage: ./detect-gates.sh [repo-root]   (default: current directory)
set -uo pipefail
cd "${1:-.}"

echo "== hook chains =="
[ -d .husky ] && ls .husky | grep -v "^_" | sed 's/^/  husky: /'
[ -f .lintstagedrc* ] || ls .lintstagedrc* 2>/dev/null | sed 's/^/  /'
grep -l "lint-staged" package.json 2>/dev/null && echo "  lint-staged in package.json"
[ -f Makefile ] && grep -n "^ci\|^check\|^lint\|^test" Makefile | head -8 | sed 's/^/  make: /'
grep -n "\"check:\|\"test:\|\"lint:" package.json 2>/dev/null | head -8 | sed 's/^/  npm: /'

echo
echo "== parity / golden fixture cascade risk =="
find . -path ./node_modules -prune -o -type d \( -name "fixtures" -o -name "__snapshots__" -o -name "golden*" \) -print 2>/dev/null | head -5
grep -rln "regenerate the fixture\|parity" --include="*.md" --include="*.py" --include="*.ts" . 2>/dev/null | grep -v node_modules | head -5
echo "  ^ if your change alters parser/gate BEHAVIOR, these files likely need the same change"

echo
echo "== load-sensitive flaky candidates (hard timeouts) =="
grep -rn "TIMEOUT = \|timeout(" --include="*.py" --include="*.ts" tests/ test/ 2>/dev/null \
  | grep -E "= *[0-9]+\.?[0-9]*\s*$|timeout\([0-9]{3,5}\)" | head -8
echo "  ^ tests with hard timeouts fail under CI load; isolate before blaming your change"

echo
echo "== concurrent-agent hygiene =="
git status --short 2>/dev/null | head -5
git branch --show-current 2>/dev/null | sed 's/^/  branch: /'
echo "  ^ leftover files or a foreign branch will ride into your PR silently"
