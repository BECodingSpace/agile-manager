---
name: scrum-daily-checkin
description: >-
  Facilitates a fast solo daily Scrum check-in synced with the active GitHub
  Milestone and local Git activity. Use when the user asks for a daily standup,
  sprint status check-in, blocker review, or asks what to work on next today.
---

# Daily Check-In

Provides a quick, context-rich daily standup using live GitHub Milestone state and recent Git commits, enforces WIP limits, flags pacing risks early, and logs progress.

## Procedure

1. **Load configuration and active Sprint Milestone**
   Read `scrum/config.md` (`wip_limit`, label taxonomy, DoD). Then fetch the active open Milestone:
   ```bash
   gh api 'repos/{owner}/{repo}/milestones?state=open' \
     --jq '.[0] | {number, title, due_on, description, open_issues, closed_issues}'
   ```
   If no open Milestone exists, let the user know there is no active sprint and offer to run `scrum-sprint-planning`.

2. **Fetch sprint issues and local Git context**
   Query all issues (open and closed) in the active Milestone and summarize points and WIP:
   ```bash
   gh issue list --state all --milestone "Sprint N" --limit 100 \
     --json number,title,state,labels | jq '{
       committed_pts: ([.[].labels[].name | select(startswith("pts:")) | ltrimstr("pts:") | tonumber] | add // 0),
       completed_pts: ([.[] | select(.state == "CLOSED") | .labels[].name | select(startswith("pts:")) | ltrimstr("pts:") | tonumber] | add // 0),
       in_progress: [.[] | select(.state == "OPEN" and ([.labels[].name] | index("status:in-progress"))) | {number, title}],
       blocked: [.[] | select(.state == "OPEN" and ([.labels[].name] | index("blocked"))) | {number, title}],
       ready: [.[] | select(.state == "OPEN" and ([.labels[].name] | index("status:ready"))) | {number, title}]
     }'
   ```
   Check local workspace activity (if commits exist):
   ```bash
   git log --oneline -n 10 2>/dev/null || true
   git status --short
   ```

3. **Present a crisp Sprint Health snapshot**
   Share a 3-line summary before asking questions:
   - **Sprint & Day:** `Sprint N` — Day X of Y (or days remaining until `due_on`)
   - **Points:** `<completed_pts>/<committed_pts> pts` closed (`<pct>%`)
   - **WIP & Blockers:** `<in_progress_count>/<wip_limit>` in progress (`#...`); `<blocked_count>` blocked

4. **Run the 3-part solo standup**
   Pre-fill observations from recent commits/PRs so the developer only confirms or adjusts:
   1. **Progress:** What moved forward since the last check-in? (Any Acceptance Criteria checked off or issues ready for review/close?)
   2. **Today's #1 focus:** Which single issue will advance the Sprint Goal most today?
   3. **Blockers or scope surprises:** Anything stuck, or any newly discovered work that needs to be captured in `status:inbox`?

5. **Apply GitHub updates (with guardrails)**
   - **WIP limit check:** Before adding `status:in-progress` to an issue, verify current open `status:in-progress` count is `< wip_limit`. If already at limit, ask the developer to finish/pause an active issue or explicitly confirm overriding the limit.
   - **Label hygiene:** Remove the previous `status:*` label whenever moving an issue (`gh issue edit <N> --remove-label "status:ready" --add-label "status:in-progress"`). Add/remove `blocked` as needed.
   - **Mid-sprint discoveries:** Log new unplanned work as an **unmilestoned** `status:inbox` issue (`gh issue create --title "..." --label "status:inbox"`). Only add to the active Milestone if explicitly swapping out an unstarted issue of equal or greater points.
   - **Closing completed work:** Only close an issue (`gh issue close <N>`) after verifying Acceptance Criteria and DoD; strip `status:in-progress,status:in-review,blocked` on close.

6. **Flag pacing risks proactively**
   Alert the developer if:
   - More than 50% of sprint days have elapsed with `< 30%` of points closed.
   - Any issue has remained `status:in-progress` across 3+ consecutive check-ins in `scrum/checkins/sprint-NNN.md`.
   Suggest concrete mitigations (split remaining scope, drop a low-priority item back to backlog, or timebox debugging).

7. **Append daily check-in log entry**
   Append a dated entry to `scrum/checkins/sprint-NNN.md` (creating it if missing) using [checkin-entry-template.md](./resources/checkin-entry-template.md).
