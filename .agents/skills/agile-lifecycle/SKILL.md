---
name: agile-lifecycle
description: >-
  Navigates and audits the 6-stage Agile Development Lifecycle (Concept,
  Inception, Iteration, Release, Maintenance, Retirement) alongside GitHub
  Milestones, Releases, and open Issues. Use when the user asks for
  overall project lifecycle status, wants to advance or switch lifecycle
  stages, or checks stage exit gates.
---

# Agile Lifecycle Navigator & Gate Auditor

Provides a unified view across all 6 stages of the Classic Agile Development Lifecycle, audits stage-gate exit criteria in the target project's `<project>/lifecycle/status.md` (never inside `agile-manager`), manages phase transitions **interactively at checkpoints**, and routes to the right stage or Solo Scrum skill.

## Stage Map

| Stage | Skill | Primary Deliverables & GitHub Signals |
| :--- | :--- | :--- |
| **1. Concept** | `agile-concept` | `lifecycle/concept/*` *(JIT modular artifacts; spikes & Go/No-Go optional by complexity)* |
| **2. Inception** | `agile-inception` | `lifecycle/inception.md` *(JIT)*, `lifecycle/adrs/`, DoR-refined MVP `Backlog` issues |
| **3. Iteration** | `scrum-backlog-grooming`, `scrum-sprint-planning`, `scrum-daily-checkin`, `scrum-sprint-review-retro` | Active Sprint Milestone, `scrum/checkins/`, `scrum/velocity.md`, `scrum/retros/` |
| **4. Release** | `agile-release` | `lifecycle/releases/vX.Y.Z.md` *(JIT)*, release checklist issues, GitHub Release |
| **5. Maintenance** | `agile-maintenance` | `lifecycle/maintenance.md` *(JIT)*, maintenance incidents/upkeep, patch releases |
| **6. Retirement** | `agile-retirement` | `lifecycle/retirement.md` *(JIT)*, `[Retirement]:` teardown issues, repo archival |

## Procedure

1. **Read-only lifecycle and Scrum check (do not modify files)**
   - Identify the target project repository and read `<project>/lifecycle/status.md` (`current_stage`, `target_release`, `active_cycle`, exit checklists, transition history). Never read or write project lifecycle status inside `agile-manager`. If `<project>/lifecycle/status.md` does not exist yet, note that lifecycle tracking is not yet initialized for that project (offer to initialize it from [status-template.md](./resources/status-template.md) upon confirmation).
   - Read `scrum/config.md` (label taxonomy and Solo Scrum parameters).

2. **Inspect live GitHub signals**
   Query open Sprint Milestones, recent GitHub Releases, and open issues:
   ```bash
   gh api 'repos/{owner}/{repo}/milestones?state=open' \
     --jq '[.[] | {number, title, due_on, open_issues, closed_issues}]'
   gh release list --limit 5
   gh issue list --state open --limit 100 --json number,title,labels | jq -r '
     .[] |
     ([.labels[].name | select(startswith("status:"))][0] // "status:none") as $sts |
     ([.labels[].name | select(startswith("priority:"))][0] // "priority:none") as $pri |
     "\($pri)\t\($sts)\t#\(.number)\t\(.title)"
   ' | sort
   ```

3. **Present a crisp Lifecycle Dashboard (read-only default)**
   Summarize:
   - **Current Stage & Cycle:** e.g., `1. Concept` (Cycle 1, target `v0.1.0`)
   - **Exit Gate Progress:** `<checked>/<total>` criteria met for the active stage
   - **Active Sprint Milestone / Latest Release:** current Sprint N (if in Stage 3) and most recent GitHub Release tag
   - **Open Issues:** counts grouped by `priority:*` / `status:*` (and Issue Type)
   If the user only asked for status or next steps, stop here and suggest the matching skill.

4. **Checkpoint 1 — Stage-Gate Audit & Transition Preview (STOP & wait)**
   When the user asks to advance or switch stages, present before editing `<project>/lifecycle/status.md`:
   - **Exit gate audit:** list every checked and unchecked criterion for the current stage in `<project>/lifecycle/status.md` (never silently skip unchecked gates; require explicit developer confirmation to override any gap)
   - **Planned edit:** exact changes to `current_stage`, `last_updated`, `active_cycle` / `target_release` (if branching from Maintenance), and the new row in **Phase Transition History** (or initialization from `./resources/status-template.md` if `<project>/lifecycle/status.md` does not exist yet)
   - **Next stage artifact preview:** list which local files and GitHub items the destination stage skill will scope (without creating any next-stage files now)
   **STOP here and wait for confirmation** before creating or editing `<project>/lifecycle/status.md`.

5. **Apply confirmed transition (only if confirmed)**
   - Create (from `./resources/status-template.md` if absent) or update only `<project>/lifecycle/status.md` (never chain a stage transition and the next stage's file creation/edits in the same turn).
   - Remind the user to commit `<project>/lifecycle/status.md` with `lifecycle: transition to <Stage>`, and offer to start the corresponding stage skill in the next turn.
