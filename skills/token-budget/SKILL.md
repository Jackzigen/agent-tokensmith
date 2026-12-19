---
name: token-budget
description: Per-task token budgets from a real 4-agent pipeline, plus the tricks that hit them — non-interactive runs, delta caches, template prompts, compressed contracts.
---

# Token Budget

Budgets from 4 days of a real pipeline (mine → verify → fix → PR across four
repos). Treat them as starting points; recalibrate per repo.

## Budget table

| Task | Typical cost | Returns |
|---|---|---|
| Bug-mining slice (300–2000 lines) | ~155k | 5–8 verified findings |
| Single bug fix + regression test | 50–80k | 1 PR |
| Architecture review / build plan | ~200k | implementation spec |
| Full test suite run | 0 direct tokens; feed back only the failure summary | the truth about your change |
| Re-mining with known-issues list | ~110k | same findings, no duplicates |

## The tricks that hit the budget

1. **Non-interactive over chat.** `--print` / `codex exec` one-shot modes avoid
   repeated context re-reading across turns. Check your provider's actual usage
   data — caching changes the arithmetic.
2. **Delta caches for repeat runs.** Any recurring computation (stats, collision
   checks, scan state) writes its result to a JSON file; the next run reads the
   cache and only recomputes the delta.
3. **Prompts as files, not history.** Template prompts live in files and are
   passed via `$(cat file)`. The main win is consistency and reuse, not raw
   input savings — identical content still costs the same to process.
4. **Compressed output contracts.** Ask for `file:line, cause, 3-line repro,
   confidence`. An unconstrained agent writes 400 lines of analysis for the same
   answer.
5. **Known-issues front-loading.** Twenty lines of "already reported" in the
   prompt saves a full analysis pass per duplicate — the single cheapest
   savings in this whole skill.
6. **Cache with invalidation.** Any recurring computation (stats, collision
   checks) caches its result — but define the cache key and a refresh rule:
   collision checks must re-fetch fresh state before you act on them.
7. **Load skills per task.** A small skill you always attach is fine; an
   irrelevant one still costs context. Attach the skill that matches the task.
