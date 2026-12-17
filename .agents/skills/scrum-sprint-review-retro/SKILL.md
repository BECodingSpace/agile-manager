---
name: scrum-sprint-review-retro
description: >-
  Closes a Scrum sprint by auditing Definition of Done on GitHub Project
  Iteration issues, handling carryover, updating velocity metrics, and running a
  solo retrospective. Use when ending a sprint or running a sprint
  review/retrospective.
---

# Sprint Review & Retrospective

Completes the active sprint cleanly: verifies Done work, routes unfinished issues out of the closing Iteration, records velocity, and captures retrospective experiments.

## Procedure

1. **Load context and active GitHub Project Iteration**
   - Read `<project>/scrum/config.md` (falling back to `agile-manager/scrum/config.md`) for DoD and GitHub Project field IDs, plus `scrum/velocity.md`.
   - Fetch all items in the closing `Iteration` (`Sprint N`) from the GitHub Project (`$PROJECT_ID`) via `gh api graphql`.
   - Read `scrum/checkins/sprint-NNN.md` (if present) for context on mid-sprint blockers or scope changes.

2. **Sprint Review (Definition of Done audit)**
   Walk through each issue in `Sprint N` with the developer:
   - **Already closed:** Confirm its Acceptance Criteria checkboxes and DoD are complete and GitHub Project `Status == "Done"`.
   - **Open & actually complete:** Verify each Acceptance Criterion and the active `scrum/config.md` DoD checklist, set GitHub Project `Status = Done`, and close cleanly (`gh issue close <N> --comment "Completed in Sprint N (DoD verified)."`).
   - **Open & incomplete:** Never grant partial story points. Decide with the developer per issue:
     - **Carry over to next sprint:** Clear the closing `Iteration` (or reassign to `Sprint N+1` once planned), keep/set GitHub Project `Status = Sprint backlog` (if immediately queued for `Sprint N+1`) or `Backlog` (if awaiting next Sprint Planning), and note what remains in a comment + `scrum/retros/sprint-NNN-retro.md`.
     - **Return to backlog / defer:** Clear GitHub Project `Iteration` (`clearProjectV2ItemFieldValue`), reset GitHub Project `Status = Backlog` (if still in the current Release Milestone) or `Status = Not in milestone` (if dropped from the current Release Milestone; also update or clear the Release Milestone), and comment `"Deferred from Sprint N. Remaining work: <details>."`.

3. **Calculate velocity and update `scrum/velocity.md`**
   - **Committed Pts:** Sum GitHub Project **Estimate** values across all issues committed to `Sprint N` (note any mid-sprint swaps in the Notes column).
   - **Completed Pts:** Sum GitHub Project **Estimate** values strictly across issues that are **closed** (`Done`) and passed DoD.
   - **Completion %:** `round(completed / committed * 100)`.
   - Recompute **Completed Sprints**, **Rolling 3-Sprint Average Velocity** (mean of the latest up-to-3 sprints' Completed Pts), and **Average Completion Rate** in `scrum/velocity.md`, and append the new sprint row.

4. **Run the Solo Retrospective**
   Facilitate a brief, blameless retrospective covering:
   - Was the Sprint Goal achieved?
   - What went well?
   - What caused friction, rework, or carryover?
   - What **1–2 concrete experiments** will we try in the next sprint?
   Write `scrum/retros/sprint-NNN-retro.md` (zero-padded 3 digits) using [retro-template.md](./resources/retro-template.md).
   If the developer agrees to change a working agreement (sprint length, WIP limit, DoR, DoD), update `<project>/scrum/config.md` (or `agile-manager/scrum/config.md` for global defaults) now.

5. **Verify closure & check release readiness**
   - Confirm no open unfinished issues remain assigned to the closing `Sprint N` Iteration in the GitHub Project.
   - Confirm `scrum/velocity.md` and `scrum/retros/sprint-NNN-retro.md` are accurate and consistent.
   - Ask whether the completed increment is ready to enter **Stage 4: Release** (`agile-release`) or continue into the next Iteration sprint (`scrum-sprint-planning`).
   - Remind the user to commit the updated `scrum/` files with `scrum: close Sprint N and record retro`.
