---
name: collision-guard
description: Before writing a line, verify nobody claimed the work — timeline cross-references, same-cause PR search, and the 5-minute race on hot repos.
---

# Collision Guard

On hot repos (active maintainers, 1000+ stars), a fresh issue is claimed within
minutes. The check is cheap; a duplicate PR costs your reputation.

## The checks (in order, before any code)

0. **Claims and repo rules first.** Read the issue's assignees, the latest
   comments for "I'm taking this" statements, and the repo's CONTRIBUTING.md —
   many repos require discussion or approval before a PR. Then check merged PRs
   that may not have closed the issue yet.
1. **Issue timeline cross-references.**
   `GET /repos/{owner}/{repo}/issues/{n}/timeline` — any `cross-referenced`,
   `connected`, or `referenced` event pointing at a PR means the issue is taken.
   Check the PR's state too: closed-unmerged sometimes frees the target.

2. **Same-root-cause PR search.**
   Titles lie. Search `repo:X is:pr is:open <key symbols>` for the *functions and
   flags* involved, not the issue title. A fix named after the symptom differs
   from yours but still collides.

3. **Local skip log.**
   When you skip a claimed target, record the issue URL and the reason in a local
   log (`.tokensmith/`, git-ignored) so you never re-check it. **Never commit
   other people's usernames** — publish the format, not the names. Re-run the
   collision check on fresh state before acting on any stored decision.

## Race strategy

- Sweep `issues?state=open&sort=created&direction=desc` on a schedule on your
  target repos — the freshest unclaimed issues are the reachable ones.
- Fix before you claim if the repo tolerates it: a PR that arrives with the
  claim beats a claim that waits for a PR.
- Losing a race is normal attrition. A clean skip with a one-line reason beats a
  duplicate PR every time. Volume is not the goal: a verified fix that gets
  merged outweighs ten closed duplicates.
