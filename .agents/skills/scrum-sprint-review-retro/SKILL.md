---
name: scrum-sprint-review-retro
description: >-
  Closes a Scrum sprint by auditing Definition of Done on GitHub Milestone
  issues, handling carryover, updating velocity metrics, running a solo
  retrospective, and closing the GitHub Milestone. Use when ending a sprint or
  running a sprint review/retrospective.
---

# Sprint Review & Retrospective

Completes the active sprint cleanly: verifies Done work, routes unfinished issues, records velocity, captures retrospective experiments, and closes the GitHub Milestone.

## Procedure

1. **Load context and active Milestone**
   - Read `scrum/config.md` (DoD, label rules) and `scrum/velocity.md`.
   - Fetch the active open Milestone:
     ```bash
     gh api 'repos/{owner}/{repo}/milestones?state=open' \
       --jq '.[0] | {number, title, due_on, description}'
     ```
   - Read `scrum/checkins/sprint-NNN.md` (if present) for context on mid-sprint blockers or scope changes.

2. **Fetch all issues in the active Sprint Milestone**
   ```bash
   gh issue list --state all --milestone "Sprint N" --limit 100 \
     --json number,title,state,labels,body,url
   ```

3. **Sprint Review (Definition of Done audit)**
   Walk through each issue in `"Sprint N"` with the developer:
   - **Already closed:** Confirm its Acceptance Criteria checkboxes and DoD are complete; strip any lingering `status:in-progress` or `status:in-review` labels if needed.
   - **Open & actually complete:** Verify each Acceptance Criterion and the `scrum/config.md` DoD checklist, then close cleanly:
     ```bash
     gh issue edit <N> --remove-label "status:in-progress,status:in-review"
     gh issue close <N> --comment "Completed in Sprint N (DoD verified)."
     ```
   - **Open & incomplete:** Never grant partial story points. Decide with the developer per issue:
     - **Carry over to next sprint:** Remove from the closing milestone (`gh issue edit <N> --remove-milestone`), ensure status is `status:ready` (stripping `status:in-progress`/`status:in-review` if needed), and note what remains in a comment + `scrum/retros/sprint-NNN-retro.md` so it is prioritized in next Sprint Planning.
     - **Return to backlog:** Remove from milestone and reset to `status:backlog` or `status:ready`:
       ```bash
       gh issue edit <N> --remove-milestone \
         --remove-label "status:in-progress,status:in-review" \
         --add-label "status:backlog"
       gh issue comment <N> --body "Deferred from Sprint N. Remaining work: <details>."
       ```

4. **Calculate velocity and update `scrum/velocity.md`**
   - **Committed Pts:** Sum GitHub Issues **"Estimate"** values across all issues committed to `"Sprint N"` (note any mid-sprint swaps in the Notes column).
   - **Completed Pts:** Sum GitHub Issues **"Estimate"** values strictly across issues that are **closed** and passed DoD.
   - **Completion %:** `round(completed / committed * 100)`.
   - Recompute **Completed Sprints**, **Rolling 3-Sprint Average Velocity** (mean of the latest up-to-3 sprints' Completed Pts), and **Average Completion Rate** in `scrum/velocity.md`, and append the new sprint row.

5. **Run the Solo Retrospective**
   Facilitate a brief, blameless retrospective covering:
   - Was the Sprint Goal achieved?
   - What went well?
   - What caused friction, rework, or carryover?
   - What **1–2 concrete experiments** will we try in the next sprint?
   Write `scrum/retros/sprint-NNN-retro.md` (zero-padded 3 digits) using [retro-template.md](./resources/retro-template.md).
   If the developer agrees to change a working agreement (sprint length, WIP limit, DoR, DoD), update `scrum/config.md` now.

6. **Close the GitHub Milestone**
   After all unfinished issues have been removed from the Milestone (`open_issues == 0` preferred):
   ```bash
   gh api -X PATCH repos/{owner}/{repo}/milestones/<milestone-number> -f state=closed
   ```

7. **Verify closure & check release readiness**
   - Confirm `gh api 'repos/{owner}/{repo}/milestones?state=open'` no longer lists `"Sprint N"`.
   - Confirm `scrum/velocity.md` and `scrum/retros/sprint-NNN-retro.md` are accurate and consistent.
   - Ask whether the completed increment is ready to enter **Stage 4: Release** (`agile-release`) or continue into the next Iteration sprint (`scrum-sprint-planning`).
   - Remind the user to commit the updated `scrum/` files with `scrum: close Sprint N and record retro`.
