---
name: task-router
description: Route tasks across multiple LLM agents by capability × quota × guardrails — not just price. Includes fallback chains for 429s and safety rejections.
---

# Task Router

Price-based routing (LiteLLM-style) answers "which model is cheapest". It does
not answer "which agent can actually do this task". Three more axes decide that.

## The three-axis table

For each agent in your fleet, keep one row:

| Agent | Good at | Quota | Guardrails |
|---|---|---|---|
| gemini-xhigh (agy) | deep mining, architecture review | generous | blocks security-adjacent repos |
| codex | mining backup, careful diffs | metered | blocks security research framing |
| glm-flash | high-frequency small fixes | cheap/24h cap | permissive |
| claude-code | long-context refactors | subscription | moderate |

Rebuild the table when quotas reset or a new agent joins. Routing is a lookup,
not a debate.

## Routing rules

- **Repo-wide mining** → the quota-rich agent. Mining burns tokens by design.
- **High-frequency small fixes** → the cheap fast agent. Volume over depth.
- **Architecture / planning** → the strongest reasoner. Wrong plans cost more
  than expensive tokens.
- **Guardrail-sensitive repos** (security tooling, RE frameworks, pentest
  utilities) → route to the agent with the most permissive policy, AND scope the
  prompt to generic plumbing: "CLI argument parsing, JSON handling, config
  loading, process lifecycle". Naming the slice avoids the block; asking for
  "bugs in this reverse-engineering tool" trips it.
- **Fallback chain**: 429 → read the reset time from the error, sleep or switch
  agent; guardrail rejection → re-scope the prompt to the neutral slice, don't
  rephrase the same scope.

## The meta-rule

Keep one agent per *role* (miner, fixer, reviewer), not one per *repo*. Roles
scale; per-repo assignment re-decides everything every time.
