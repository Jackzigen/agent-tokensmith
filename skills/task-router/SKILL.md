---
name: task-router
description: Route tasks across multiple LLM agents by capability × quota × authorization — not just price. Includes fallback chains for rate limits and scope reviews.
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
- **Guardrail-sensitive repos** → route only to agents **authorized for the
  repository and task**, and scope the prompt to the generic engineering slice
  (CLI argument parsing, JSON handling, config loading). On a safety refusal,
  stop and review the scope; do not retry the same prohibited task through
  another provider.
- **Fallback chain**: 429 → read the reset time from the error, sleep or switch
  to an agent with remaining quota for that task type. The table above is one
  practitioner's experience — verify against your own providers' policies.

## The meta-rule

Keep one agent per *role* (miner, fixer, reviewer), not one per *repo*. Roles
scale; per-repo assignment re-decides everything every time.
