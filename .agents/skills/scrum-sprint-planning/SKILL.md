---
name: scrum-sprint-planning
description: >-
  Plans and starts a new Scrum sprint using GitHub Project Iterations and DoR-verified
  Backlog issues. Use when the user wants to plan or start a sprint, calculate solo
  capacity, define a Sprint Goal, assign an Iteration, or select backlog issues
  for the next sprint.
---

# Sprint Planning

Selects DoR-verified `Backlog` issues aligned with a clear Sprint Goal within solo capacity, assigns them to the target GitHub Project **Iteration** (`Sprint N`) and **Status** (`Sprint backlog`), and initializes the sprint's daily check-in log.

## Procedure

1. **Ensure no previous sprint Iteration still has open unfinished items**
   Query the project's GitHub Project (`$PROJECT_ID` from `<project>/scrum/config.md`) `Iteration` configuration and open items via `gh api graphql`. If the previous `Sprint N-1` still has open items in `Sprint backlog`, `In progress`, or `In review`, stop and ask the user whether to run `scrum-sprint-review-retro` to close it before planning the next sprint.

2. **Load configuration, lifecycle stage, velocity, and retro experiments**
   - Read `<project>/scrum/config.md` (falling back to `agile-manager/scrum/config.md`) for `sprint_length_days`, `initial_capacity_points`, GitHub Project field IDs, and DoR.
   - Read the target project's `<project>/lifecycle/status.md` (never inside `agile-manager`; if absent, initialize from `.agents/skills/agile-lifecycle/resources/status-template.md` only with developer confirmation): if `current_stage` is `1. Concept` or `2. Inception`, remind the developer to confirm Inception readiness and transition `<project>/lifecycle/status.md` to `3. Iteration`; if `5. Maintenance`, note starting a new Iteration cycle (`active_cycle` and `target_release`).
   - Read `scrum/velocity.md` for the rolling 3-sprint average velocity.
   - Check `scrum/retros/` for the most recent `sprint-*-retro.md` and note any agreed process experiments to carry into this sprint.

3. **Calculate target sprint capacity**
   - Start from the rolling 3-sprint average velocity (or `initial_capacity_points` from `scrum/config.md` if `Completed Sprints: 0`).
   - Ask the developer if they have reduced availability, PTO, or competing commitments during this sprint window, and scale target points proportionally (e.g., 7/10 working days = 70% capacity).

4. **List DoR-verified `Backlog` issues from the GitHub Project**
   Query open items in the GitHub Project where `Status == "Backlog"` (excluding `Not in milestone`), showing `Priority`, `Estimate`, `Type`, `Milestone`, `#number`, and `title`.
   Verify each candidate issue has a native **Type**, **Priority**, **Estimate** (`<= 8`), and Acceptance Criteria checkboxes; if not, refine it via `scrum-backlog-grooming` before pulling it into `Sprint backlog`.

5. **Define the Sprint Goal and select issues**
   - Collaborate with the developer to craft a concise, single-sentence **Sprint Goal**.
   - Select DoR-verified `Backlog` issues (prioritizing carried-over items noted in the previous sprint retro and `P0`/`P1` items aligned with the goal) up to the target capacity using their GitHub Project **Estimate** values.
   - If committed points exceed **110%** of target capacity, explicitly warn against over-commitment and confirm before proceeding.

6. **Assign Sprint `Iteration` and `Sprint backlog` status in the GitHub Project**
   - Verify the target `Sprint N` Iteration ID and dates in the GitHub Project (`Iteration` field ID from `<project>/scrum/config.md`; create/update Iterations via `updateProjectV2Field` if additional sprints are needed).
   - For each selected issue, use `updateProjectV2ItemFieldValue` on the GitHub Project to:
     - Set **Iteration** to `Sprint N`
     - Set **Status** to `Sprint backlog` (or keep `In progress` if carried over and within `wip_limit`).

7. **Initialize the sprint check-in log**
   Create `scrum/checkins/sprint-NNN.md` (3-digit zero-padded, e.g., `sprint-001.md`) using [checkin-log-template.md](./resources/checkin-log-template.md), filling in Sprint title, Iteration dates, Sprint Goal, capacity vs. committed points, and active retro experiment.

8. **Verify sprint state**
   Re-query the GitHub Project for all items in `Iteration == "Sprint N"`, confirm item count and total committed `Estimate` points, and remind the user to commit `scrum/checkins/sprint-NNN.md` with `scrum: plan Sprint N`.
