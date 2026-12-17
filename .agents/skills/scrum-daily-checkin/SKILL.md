---
name: scrum-daily-checkin
description: >-
  Facilitates a fast solo daily Scrum check-in synced with the active GitHub
  Project Iteration and local Git activity. Use when the user asks for a daily
  standup, sprint status check-in, blocker review, or asks what to work on next
  today.
---

# Daily Check-In

Provides a quick, context-rich daily standup using live GitHub Project Iteration state and recent Git commits, enforces WIP limits, flags pacing risks early, and logs progress.

## Procedure

1. **Load configuration and active GitHub Project Iteration**
   Read `<project>/scrum/config.md` (falling back to `agile-manager/scrum/config.md`) for `wip_limit`, GitHub Project field IDs (`$PROJECT_ID`), and DoD. Then fetch the GitHub Project items via `gh api graphql` and identify the current active `Iteration` (`Sprint N`). If no sprint `Iteration` has assigned items, let the user know there is no active sprint and offer to run `scrum-sprint-planning`.

2. **Fetch sprint issues and local Git context**
   From the GitHub Project query, summarize committed/completed `Estimate` points and group items in the active `Iteration` by `Status` (`Sprint backlog`, `In progress`, `In review`, `Done`).
   Check local workspace activity (if commits exist):
   ```bash
   git log --oneline -n 10 2>/dev/null || true
   git status --short
   ```

3. **Present a crisp Sprint Health snapshot**
   Share a 3-line summary before asking questions:
   - **Sprint & Day:** `Sprint N` — Day X of Y (start–end dates)
   - **Points:** `<completed_pts>/<committed_pts> pts` closed (`<pct>%`)
   - **WIP & Blockers:** `<in_progress_count>/<wip_limit>` in progress (`#...`); `<blocker notes or None>`

4. **Run the 3-part solo standup**
   Pre-fill observations from recent commits/PRs so the developer only confirms or adjusts:
   1. **Progress:** What moved forward since the last check-in? (Any Acceptance Criteria checked off or issues ready for `In review` / `Done`?)
   2. **Today's #1 focus:** Which single issue will advance the Sprint Goal most today?
   3. **Blockers or scope surprises:** Anything stuck, or any newly discovered work that needs to be captured in `Backlog` (current milestone) or `Not in milestone` (deferred)?

5. **Apply GitHub Project updates (with guardrails)**
   - **WIP limit check:** Before moving an item to `In progress`, verify current open `In progress` count in the active `Iteration` is `< wip_limit`. If already at limit, ask the developer to finish/pause an active item or explicitly confirm overriding the limit.
   - **Status updates:** Update GitHub Project `Status` via `updateProjectV2ItemFieldValue` (`Not in milestone` → `Backlog` → `Sprint backlog` → `In progress` → `In review` → `Done`; within an active sprint: `Sprint backlog` → `In progress` → `In review` → `Done`). Record any blockers in issue comments and the check-in log.
   - **Mid-sprint discoveries:** Log new unplanned work as a GitHub Issue added to the GitHub Project with **no** `Iteration` assigned and `Status = Backlog` (if targeted for the current Release Milestone) or `Status = Not in milestone` (if outside/deferred from the current Release Milestone). Only assign to the active `Iteration` if explicitly swapping out an unstarted issue of equal or greater `Estimate`.
   - **Closing completed work:** Only close an issue (`gh issue close <N>`) after verifying Acceptance Criteria and DoD, and set GitHub Project `Status = Done`.

6. **Flag pacing risks proactively**
   Alert the developer if:
   - More than 50% of sprint days have elapsed with `< 30%` of points closed.
   - Any issue has remained `In progress` across 3+ consecutive check-ins in `scrum/checkins/sprint-NNN.md`.
   Suggest concrete mitigations (split remaining scope, drop a low-priority item back to `Backlog` or `Not in milestone`, or timebox debugging).

7. **Append daily check-in log entry**
   Append a dated entry to `scrum/checkins/sprint-NNN.md` (creating it if missing) using [checkin-entry-template.md](./resources/checkin-entry-template.md).
