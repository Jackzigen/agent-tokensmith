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

2. **Load-sensitive flaky tests.**
   Tests with hard timeouts (`TIMEOUT = 5`, `timeout(5000)`) or subprocess
   fakes fail when the machine is busy — and your machine IS busy when agents
   run in parallel. If a test fails in a full run but passes isolated, and it
   has a hard timeout, it's load flake, not your regression. Re-run isolated
   before rewriting anything. Note it in the PR.

3. **Hook chain discovery.**
   Read `.husky/`, `lint-staged` config, `Makefile` CI targets, `CONTRIBUTING.md`
   "merge gate" sections. Write down the exact pre-PR command (ours: `pnpm
   check:changed`, theirs: `make ci`, `npm run test:focused`, `make
   parity-fixtures`). Never `--no-verify`: if a gate is genuinely broken, say so
   in the PR and let the maintainer decide.

4. **Concurrent-agent hygiene.**
   Before every commit: `git status` and `git branch --show-current`. Multi-agent
   pipelines share working directories; your fix belongs on your branch, the
   other agent's on theirs. Uncommitted leftovers from another tick will ride
   into your PR silently.
