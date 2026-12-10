---
name: scrum-sprint-planning
description: >-
  Plans and starts a new Scrum sprint using GitHub Milestones and ready GitHub
  Issues. Use when the user wants to plan or start a sprint, calculate solo
  capacity, define a Sprint Goal, create a Sprint Milestone, or select backlog
  issues for the next sprint.
---

# Sprint Planning

Creates the next Sprint Milestone on GitHub, selects `status:ready` issues aligned with a clear Sprint Goal within solo capacity, and initializes the sprint's daily check-in log.

## Procedure

1. **Ensure no previous sprint is still open**
   ```bash
   gh api 'repos/{owner}/{repo}/milestones?state=open' \
     --jq '.[] | {number, title, due_on, open_issues, closed_issues}'
   ```
   If an open Sprint Milestone already exists, stop and ask the user whether to run `scrum-sprint-review-retro` to close it before planning the next sprint.

2. **Load configuration, lifecycle stage, velocity, and retro experiments**
   - Read `scrum/config.md` (`sprint_length_days`, `initial_capacity_points`, DoR).
   - Read the target project's `<project>/lifecycle/status.md` (never inside `agile-manager`; if absent, initialize from `.agents/skills/agile-lifecycle/resources/status-template.md` only with developer confirmation): if `current_stage` is `1. Concept` or `2. Inception`, remind the developer to confirm Inception readiness and transition `<project>/lifecycle/status.md` to `3. Iteration`; if `5. Maintenance`, note starting a new Iteration cycle (`active_cycle` and `target_release`).
   - Read `scrum/velocity.md` for the rolling 3-sprint average velocity.
   - Check `scrum/retros/` for the most recent `sprint-*-retro.md` and note any agreed process experiments to carry into this sprint.

3. **Calculate target sprint capacity**
   - Start from the rolling 3-sprint average velocity (or `initial_capacity_points` from `scrum/config.md` if `Completed Sprints: 0`).
   - Ask the developer if they have reduced availability, PTO, or competing commitments during this sprint window, and scale target points proportionally (e.g., 7/10 working days = 70% capacity).

4. **List ready backlog issues**
   Fetch unmilestoned open issues labeled `status:ready`:
   ```bash
   gh issue list --state open --label "status:ready" --search "no:milestone" --limit 100 \
     --json number,title,labels | jq -r '
       .[] |
       ([.labels[].name | select(startswith("priority:"))][0] // "priority:none") as $pri |
       ([.labels[].name | select(startswith("pts:"))][0] // "pts:?") as $pts |
       ([.labels[].name | select(. == "carryover")][0] // "") as $carry |
       "\($pri)\t#\(.number)\t\($pts)\t\($carry)\t\(.title)"
     ' | sort
   ```
   If any candidate issue is missing `pts:*` or Acceptance Criteria, pause to refine it via `scrum-backlog-grooming` before pulling it into the sprint.

5. **Define the Sprint Goal and select issues**
   - Collaborate with the developer to craft a concise, single-sentence **Sprint Goal**.
   - Select `status:ready` issues (prioritizing `carryover` and `priority:P0`/`P1` items aligned with the goal) up to the target capacity.
   - If committed points exceed **110%** of target capacity, explicitly warn against over-commitment and confirm before proceeding.

6. **Determine Sprint number and dates**
   Count existing milestones to get the next Sprint number `N` (or confirm `N` with the user):
   ```bash
   gh api 'repos/{owner}/{repo}/milestones?state=all' \
     --jq '{count: length, titles: [.[].title]}'
   ```
   Compute `start_date` (`YYYY-MM-DD`) and `due_on` (`YYYY-MM-DDT23:59:59Z`, `sprint_length_days` after start, or the end of the final Friday for a 2-week Mon–Fri sprint).

7. **Create the GitHub Milestone and assign issues**
   ```bash
   gh api -X POST repos/{owner}/{repo}/milestones \
     -f title="Sprint N" \
     -f due_on="YYYY-MM-DDT23:59:59Z" \
     -f description="Goal: <one-sentence Sprint Goal>
Start: YYYY-MM-DD
Capacity: <target> pts"
   ```
   Assign each selected issue to `"Sprint N"`:
   ```bash
   gh issue edit <issue-number> --milestone "Sprint N"
   ```
   If `carryover` issues still carry `status:in-progress` from before, keep or confirm their status against `wip_limit`.

8. **Initialize the sprint check-in log**
   Create `scrum/checkins/sprint-NNN.md` (3-digit zero-padded, e.g., `sprint-001.md`) using [checkin-log-template.md](./resources/checkin-log-template.md), filling in Sprint title, Milestone number, dates, Sprint Goal, capacity vs. committed points, and active retro experiment.

9. **Verify sprint state**
   Confirm all selected issues appear in the Milestone and sum their points:
   ```bash
   gh issue list --state open --milestone "Sprint N" --limit 100 \
     --json number,title,labels | jq '{
       count: length,
       committed_pts: ([.[].labels[].name | select(startswith("pts:")) | ltrimstr("pts:") | tonumber] | add // 0),
       issues: [.[] | {number, title}]
     }'
   ```
   Remind the user to commit `scrum/checkins/sprint-NNN.md` with `scrum: plan Sprint N`.
