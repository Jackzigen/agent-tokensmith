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
| Full test suite run | 0 tokens (local compute) | the truth about your change |
| Re-mining with known-issues list | ~110k | same findings, no duplicates |

## The tricks that hit the budget

1. **Non-interactive over chat.** `--print` / `codex exec` one-shot modes skip
   the conversation turns. Chat rounds cost the whole context every turn.
2. **Delta caches for repeat runs.** Any recurring computation (stats, collision
   checks, scan state) writes its result to a JSON file; the next run reads the
   cache and only recomputes the delta.
3. **Prompts as files, not history.** Template prompts live in `/tmp/*.txt` and
   are passed via `$(cat file)`. Re-typing or re-explaining in chat pays context
   rent every message.
4. **Compressed output contracts.** Ask for `file:line, cause, 3-line repro,
   confidence`. An unconstrained agent writes 400 lines of analysis for the same
   answer.
5. **Known-issues front-loading.** Twenty lines of "already reported" in the
   prompt saves a full analysis pass per duplicate — the single cheapest
   savings in this whole skill.
6. **The meta-rule.** Every prompt and every skill should be small enough that
   you never hesitate to include it. A 5k-char skill you always attach beats a
   20k-char skill you usually skip.
