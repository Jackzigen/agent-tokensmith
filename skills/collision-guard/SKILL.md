---
name: collision-guard
description: Before writing a line, verify nobody claimed the work — timeline cross-references, same-cause PR search, and the 5-minute race on hot repos.
---

# Collision Guard

On hot repos (active maintainers, 1000+ stars), a fresh issue is claimed within
minutes. The check is cheap; a duplicate PR costs your reputation.

## The three checks (in order, before any code)

1. **Issue timeline cross-references.**
   `GET /repos/{owner}/{repo}/issues/{n}/timeline` — any `cross-referenced`,
   `connected`, or `referenced` event pointing at a PR means the issue is taken.
   Check the PR's state too: closed-unmerged sometimes frees the target.

2. **Same-root-cause PR search.**
   Titles lie. Search `repo:X is:pr is:open <key symbols>` for the *functions and
   flags* involved, not the issue title. A fix named after the symptom differs
   from yours but still collides.

3. **Blacklist of serial claimers.**
   Some contributors file issues and self-claim within the minute ("I'm taking
   this one — PR to follow"). After you lose two races to the same account, add
   their issues to a local skip list. Keep the blacklist in `.tokensmith/` (git-
   ignored). **Never commit real usernames** — publish the format, not the names.

## Race strategy

- Sweep `issues?state=open&sort=created&direction=desc` every 30 minutes on your
  target repos; 30 minutes is the longest window you still win.
- Claim fast but **fix before you claim** if the repo tolerates it: a PR that
  arrives with the claim beats a claim that waits for a PR.
- Losing a race is normal attrition. A clean skip with a one-line reason beats a
  duplicate PR every time.
