---
name: mining-slices
description: Mine a large codebase for real bugs with minimal tokens — slice by directory, front-load known issues, filter by confidence, compress the output contract.
---

# Mining Slices

Feed an AI agent a whole 125-file repo and it burns context re-reading files and
re-reporting known issues. Slice it instead.

## The method

1. **Slice by directory**, not by repo. One `codex exec` / `agy --print` call per
   slice, 300–2000 lines per slice. Each slice yields 5–8 findings.
2. **Front-load a DO-NOT-RE-REPORT list.** Paste the known issues (open PRs, your
   past findings, the repo's own TODOs) into the prompt head. This cuts ~30% of
   wasted analysis on problems someone already claimed.
3. **Confidence filter before verification.** Ask for `confidence ≥ 75%` in the
   prompt and discard everything below — verifying a weak finding costs more
   tokens than the finding is worth.
4. **Compressed output contract.** Require exactly: `file:line`, root cause in one
   sentence, a 3-line repro with expected vs actual, confidence %, S/M size. No
   essays. A good slice report is under 300 lines.

## Template prompt

```text
Mine bugs in <repo> (<what it does>). Slice: <directories>.

Known already-reported (DO NOT re-report): <list, or "search issues first">

Bug families: <5-8 families that fit this code, e.g. off-by-one in offset math,
empty-array guards, UTF-8 boundary cuts, signed/unsigned confusion>

For each bug: exact file+line, root cause, minimal repro (input + expected vs
actual), confidence %, S/M size. Target 5-8 findings, confidence ≥75% only.
Read-only — do not modify files. Final numbered report.
```

## Budget

One slice ≈ 155k tokens end-to-end and returns 5–8 verified findings. Three
slices cover most of a mid-size repo. Mining the whole repo in one shot costs
more and returns fewer usable findings — context dilution makes the agent
generic.
