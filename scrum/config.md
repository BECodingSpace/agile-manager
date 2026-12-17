# Scrum Configuration & Working Agreements (Default Template)

This file defines default Solo Scrum parameters, the standard GitHub Project field schema, Release Milestone conventions, Definition of Ready (DoR), and core Definition of Done (DoD). Project-specific GitHub Project IDs, field/option IDs, target repositories, and synced DoD criteria live in `<project>/scrum/config.md`. Scrum governs **Stage 3: Iteration** within the 6-stage Agile Development Lifecycle tracked per project in `<project>/lifecycle/status.md` (template: [status-template.md](../.agents/skills/agile-lifecycle/resources/status-template.md)).

## Sprint & Capacity Parameters

```yaml
sprint_length_days: 14          # 2-week classic sprints (10 working days, Mon–Fri)
sprint_naming: "Sprint N"       # GitHub Project Iteration title format (e.g., Sprint 1)
initial_capacity_points: 13     # Baseline until >= 1 completed sprint exists in scrum/velocity.md
wip_limit: 2                    # Max concurrent open items in GitHub Project Status `In progress`
story_point_scale: [1, 2, 3, 5, 8]  # Modified Fibonacci; split any issue > 8 points
```

## GitHub Project & Issue Field Taxonomy

A linked **GitHub Project** + native **Issue Types** are the single source of truth for workflow state—do **not** duplicate `status:*` or `priority:*` as repository labels. Store each project's concrete Project node ID, field IDs, and single-select option IDs in `<project>/scrum/config.md`.

### Standard GitHub Project Fields

| Field | Type | Standard Values / Options | Meaning |
| :--- | :--- | :--- | :--- |
| **Status** | Single select | `Not in milestone` | Deferred or future-release item not targeted for the current Release Milestone |
| | | `Backlog` | Current Release Milestone item not yet pulled into a sprint (unrefined or DoR-refined) |
| | | `Sprint backlog` | DoR-verified, estimated (`<= 8` pts) item committed to the active sprint and awaiting start |
| | | `In progress` | Actively being worked on (counted against `wip_limit`) |
| | | `In review` | Implementation complete; awaiting PR merge or DoD check |
| | | `Done` | Verified against Definition of Done and closed |
| **Priority** | Single select | `P0` | Critical / urgent |
| | | `P1` | High |
| | | `P2` | Normal / medium |
| | | `P3` | Low / nice-to-have |
| **Estimate** | Number | `1`, `2`, `3`, `5`, `8` | Modified Fibonacci story points (split any item `> 8`) |
| **Iteration** | Iteration | `Sprint 1`..`Sprint N` | 14-day sprint cadence |

### Native Issue Types & Release Milestones

- **Native Issue Type:** `Epic` (parent workstream), `Feature`, `Story` (user-facing capability), `Task` (chores/ops, or `[Spike]:` timeboxed research), `Bug` (defects/incidents).
- **GitHub Milestones:** Track Release targets (e.g., `vX.Y.Z` with target `due_on`).

## Definition of Ready (DoR)

An issue may only move to GitHub Project Status `Sprint backlog` and enter a Sprint Iteration when all of the following hold:

- [ ] Clear goal or user value is described in the issue body
- [ ] Concrete, testable Acceptance Criteria checkboxes are written
- [ ] Estimated in the GitHub Project **"Estimate"** field (`1`, `2`, `3`, `5`, or `8`); spikes specify an explicit timebox
- [ ] Known dependencies or external blockers are identified (and not blocking start)
- [ ] Assigned a native GitHub Issue **Type** (`Epic`, `Feature`, `Story`, `Task`, or `Bug`) and GitHub Project **Priority** (`P0`–`P3`)

## Definition of Done (DoD)

An issue may only be closed (`gh issue close`), moved to GitHub Project Status `Done`, and counted toward sprint velocity when all of the following hold (plus any project-specific checks in `<project>/scrum/config.md`):

### Core Solo Scrum Checks
- [ ] All Acceptance Criteria checkboxes on the GitHub Issue are verified and checked off
- [ ] Code/artifacts build cleanly and relevant automated tests or verification checks pass
- [ ] Changes are committed cleanly referencing `#<issue>` (or merged via PR with `Closes #<issue>`)
- [ ] Relevant documentation (`README.md`, comments, or guides) is updated if behavior changed
- [ ] GitHub Project **Status** is set to `Done` when closing the issue
