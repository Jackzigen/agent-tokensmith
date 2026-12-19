# agent-tokensmith

**A preflight toolkit for AI coding agents contributing to unfamiliar repositories.**

Checks and workflows for duplicate-work prevention, hidden CI gates, and token
budgeting — built for the moment *before* you start coding, which is where most
wasted tokens happen.

Distilled from experience contributing **100 merged pull requests across 15
open-source repositories** — including [morluto/rea](https://github.com/morluto/rea)
and [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) — by a
multi-agent pipeline running these exact methods.

[![License: MIT](https://img.shields.io/badge/License-MIT-0F766E?style=for-the-badge)](LICENSE)
![100 merged PRs](https://img.shields.io/badge/100_merged_PRs-15_repos-1E293B?style=for-the-badge)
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

Merged PRs by repository (queried via the GitHub API, snapshot 2026-12-19;
[reproducible query](https://github.com/search?q=is%3Apr+author%3AJackzigen+is%3Amerged+is%3Apublic&type=pullrequests)):

| Repository | Merged |
|---|---:|
| [l0ng-ai/openidea](https://github.com/l0ng-ai/openidea) | 35 |
| [HKUDS/Vibe-Trading](https://github.com/HKUDS/Vibe-Trading) | 23 |
| [stablyai/orca](https://github.com/stablyai/orca) | 20 |
| [erkamyaman/rust-anything](https://github.com/erkamyaman/rust-anything) | 6 |
| [erkamyaman/safe-anything](https://github.com/erkamyaman/safe-anything) | 4 |
| [farion1231/cc-switch](https://github.com/farion1231/cc-switch) | 2 |
| [morluto/rea](https://github.com/morluto/rea) | 2 |
| 8 other repositories | 8 |
| **Total** | **100** |

Account-level snapshot at the same date: 73 further pull requests open across
13 repositories (not counted as merged work). See
[docs/evidence.md](docs/evidence.md) for the query and dedup rules.

Every bug fix above carries a failing-before regression test. A few merged PRs
are documentation improvements; they are counted as contributions, not as
verified defect fixes.

## Ethics & attribution

Automated contribution tooling earns its keep only while it stays honest:

- **Check each target repo's CONTRIBUTING.md and AI policy before contributing.**
- **Disclose AI involvement** where the repo asks for it; several large projects do.
- **A human reads every diff before it is submitted.** The pipeline proposes; a
  person approves and is responsible for what lands.
- **Collision checks run before implementation** so maintainers never see a
  duplicate of work already in flight.
- **History is mixed**: the 100 merged PRs include verified defect fixes with
  failing-before tests, and smaller documentation improvements. Both are counted
  as contributions; only the former is cited as evidence of the mining method.

## License

MIT — see [LICENSE](LICENSE).
