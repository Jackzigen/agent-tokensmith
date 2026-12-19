# Evidence — how the numbers in this README were produced

Snapshot date: **2026-12-19**. All queries hit the public GitHub API.

## Merged PRs: 100 across 15 repositories

Query (reproducible in any browser):

```
https://github.com/search?q=is%3Apr+author%3AJackzigen+is%3Amerged+is%3Apublic&type=pullrequests
```

Or via the API:

```
GET /search/issues?q=is:pr+is:merged+author:Jackzigen+-user:Jackzigen
```

Per-repository counts (top contributors):

| Repository | Merged |
|---|---:|
| l0ng-ai/openidea | 35 |
| HKUDS/Vibe-Trading | 23 |
| stablyai/orca | 20 |
| erkamyaman/rust-anything | 6 |
| erkamyaman/safe-anything | 4 |
| farion1231/cc-switch | 2 |
| morluto/rea | 2 |
| sleepytoken / tear / iDroid / langcore / bla / bowel / pinky / linger (1 each) | 8 |
| **Total** | **100** |

Exclusions and dedup rules:
- **Own repositories** (`Jackzigen/*`) are excluded — self-merging is not an
  open-source contribution.
- **One row per repository**: the per-repo numbers are the API's merged count
  for that repo at snapshot time; PRs do not double-count across rows.
- **Browser, API, and CLI queries return the same set** for the same filters;
  the API is authoritative here.
- **freefall** and any repo with 0 merged PRs at snapshot time are excluded from
  this table by definition (the table counts merged work only) — their open PRs
  are covered by the account-level open snapshot below.

## What is and is not claimed

- The 100 includes **verified defect fixes with failing-before regression
  tests** (the evidence cited for the mining and pr-gate skills) **and** smaller
  documentation improvements. Both are real merged contributions; only the
  former demonstrates the mining method.
- The **73 open** PRs at snapshot time are an account-level fact, not merged
  work, and are never added to the merged count.
- Closed-unmerged PRs (attrition: collisions, maintainer scope calls, superseded
  approaches) are normal pipeline losses and are not hidden or netted out.

## Recomputing

The numbers drift as PRs merge. To refresh:

```bash
gh search prs --author Jackzigen --merged --limit 200 --json repository --jq '
  [.[].repository.nameWithOwner] | group_by(.) | map({repo: .[0], n: length})'
```

Update the README table and this file's snapshot date in the same commit.
