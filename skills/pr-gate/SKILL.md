---
name: pr-gate
description: Pre-PR checklist that detects repo-specific traps — parity fixtures, load-sensitive flaky tests, hook chains — before CI finds them for you.
---

# PR Gate

Every repo has gates the README never mentions. Tripping one costs a CI round
trip (10–40 min) or a closed PR. Detect them from the working tree in two
minutes.

## The four checks

1. **Parity / golden fixture cascade.**
   Signs: `clients/<other-language>/` mirroring `src/<language>/`, dirs named
   `fixtures/`, `__snapshots__/`, `golden*`, files mentioning `parity` or
   "regenerate the fixture". If your change alters parser/gate *behavior* (not
   just adds a function), the fixture and the port must be regenerated in the
   same PR — or the target is out of scope for a quick fix. Grep before you
   commit, not after CI fails.

2. **Load-sensitive flaky tests — verify, don't assume.**
   Tests with hard timeouts (`TIMEOUT = 5`, `timeout(5000)`) can fail when the
   machine is busy. But full-run-fails/isolated-passes does NOT prove load flake:
   it can also be shared state, ordering, or a real regression. Compare the base
   branch and your branch in the same environment, run the suite repeatedly, and
   if evidence is inconclusive, mark the failure unresolved in the PR — never
   auto-skip.

3. **Hook chain discovery.**
   Read `.husky/`, `lint-staged` config, `Makefile` CI targets, `CONTRIBUTING.md`
   "merge gate" sections. Write down the exact pre-PR command (ours: `pnpm
   check:changed`, theirs: `make ci`, `npm run test:focused`, `make
   parity-fixtures`). Never `--no-verify`: if a gate is genuinely broken, say so
   in the PR and let the maintainer decide.

4. **Concurrent-agent hygiene — isolate, don't just observe.**
   `git status` only shows you the mess after it happens. Give every writing
   agent its own `git worktree`, one writer per file, and review `git diff
   --cached` before committing so leftovers from another tick cannot ride into
   your PR. Pause on unexpected changes instead of committing around them.

## Pre-submit gates (run every time)

- [ ] Read the repo's CONTRIBUTING.md and AI policy; disclose AI involvement if asked
- [ ] Human review of the full diff — you are responsible for what lands
- [ ] Regression test demonstrably fails before the fix and passes after
- [ ] Collision check re-run against fresh state (see collision-guard)
