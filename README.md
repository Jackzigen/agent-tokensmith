# agent-tokensmith

**Agent Skills that teach any AI coding agent to spend fewer tokens on more work.**
Battle-tested over 4 days of real open-source contributions: **100+ merged PRs
across 15 repositories** — including [morluto/rea](https://github.com/morluto/rea)
(★502k, #4 on all of GitHub) and
[walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) (★13.6k
in its first 24 hours) — produced by a four-agent pipeline running these exact
methods.

[![License: MIT](https://img.shields.io/badge/License-MIT-0F766E?style=for-the-badge)](LICENSE)
![PRs in 4 days](https://img.shields.io/badge/4_days-100%2B_merged_PRs-1E293B?style=for-the-badge)
![Skills](https://img.shields.io/badge/skills-5-7C3AED?style=for-the-badge)

English · [简体中文](README.zh-CN.md)

---

## Who this is for

You run AI coding agents (Claude Code, Codex CLI, Gemini CLI, Antigravity, or a
custom pipeline) and any of these hurts:

- A repo-wide bug-mining run burns 400k tokens and returns 3 usable findings
- Two of your agents just committed to the same branch
- CI failed on a golden fixture you didn't know existed
- An issue you meant to fix was claimed 12 minutes after it was filed
- You pay premium-model prices for work a cheap model does fine

**Not for you if** you only ever change ten lines at a time in one repo — this
pack pays for itself at multi-repo, multi-agent, or mining scale.

## What's inside

Five self-contained skills. Each under 5,000 characters — a token-saving skill
that itself wastes tokens would be self-defeating.

| Skill | What it saves you from |
|---|---|
| [mining-slices](skills/mining-slices/SKILL.md) | whole-repo context dumps, duplicate findings, essay-length reports |
| [task-router](skills/task-router/SKILL.md) | wrong-agent assignments, 429 surprises, guardrail rejections |
| [collision-guard](skills/collision-guard/SKILL.md) | duplicate PRs, lost races, wasted implementation time |
| [pr-gate](skills/pr-gate/SKILL.md) | parity-fixture CI failures, load-flake misdiagnosis, hook surprises |
| [token-budget](skills/token-budget/SKILL.md) | chat-loop rent, recomputed deltas, unconstrained output |

## Install

**Claude Code / Hermes** (Agent Skills format):
```bash
git clone https://github.com/Jackzigen/agent-tokensmith.git
cp -r agent-tokensmith/skills/* ~/.claude/skills/   # or ~/.hermes/<profile>/skills/
```

**Any agent**: the SKILL.md files are plain markdown — paste one into your
system prompt or a project note when you start the matching task. Nothing here
requires a runtime; the `scripts/` are optional zero-dependency bash helpers.

## Proof

Live numbers from the pipeline that produced this pack (verified via the GitHub
API before every README push):

| Repository | Stars | Merged | Open |
|---|---|---|---|
| [l0ng-ai/openidea](https://github.com/l0ng-ai/openidea) | — | 35 | 2 |
| [stablyai/orca](https://github.com/stablyai/orca) | — | 20 | 20 |
| [HKUDS/Vibe-Trading](https://github.com/HKUDS/Vibe-Trading) | — | 23 | 0 |
| [morluto/rea](https://github.com/morluto/rea) | ★502k | 2 | 2 |
| [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) | ★13.6k | 0 | 24 |
| + 10 more repos | — | 16 | — |
| **Total** | — | **100+** | **73** |

Every fix carries a failing-before regression test. Collision checks run before
implementation; race losses are recorded, not hidden.

## Ethics & attribution

Automated contribution tooling earns its keep only while it stays honest:

- **AI attribution stays visible.** PRs produced by agents say so, in the PR body
  and in the commit trail.
- **A human review gate is part of the pipeline.** Nothing is merged without a
  person reading it. The radar proposes; you dispose.
- **Collision checks protect maintainers.** Duplicate PRs waste their time more
  than ours — `collision-guard` exists to prevent exactly that.
- **No fake volume.** Fixes are real bugs with failing-before tests. Docs-drive-by
  and whitespace mass-edits are not contributions.

If your use case is "farm a contribution graph", this pack will work — and you
will deserve the reputation that follows. Don't.

## License

MIT — see [LICENSE](LICENSE).
