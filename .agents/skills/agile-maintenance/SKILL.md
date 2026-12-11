---
name: agile-maintenance
description: >-
  Facilitates Stage 5 (Maintenance) of the Agile Development Lifecycle:
  production health reviews, P0 incident/hotfix triage, routine dependency and
  tech-debt upkeep, and deciding when to start a new Iteration cycle or enter
  Retirement. Use when supporting shipped software or triaging production bugs.
---

# Stage 5: Maintenance

Keeps shipped releases reliable in production, handles urgent `priority:P0` hotfixes with strict scope hygiene, and routes accumulated feature requests into either a new Iteration cycle or Retirement. Works **interactively in checkpoints** — never pre-creates runbooks, files GitHub Issues, or branches stages without confirmation.

## Procedure

1. **Read-only Maintenance context & GitHub state check (do not write files yet)**
   - Identify the target project repository and read `<project>/lifecycle/status.md` (never track project status inside `agile-manager`; if absent, initialize from `.agents/skills/agile-lifecycle/resources/status-template.md` only upon confirmation), `<project>/lifecycle/maintenance.md` (if present), and `scrum/config.md`.
   - Inspect open maintenance issues, open bugs, recent releases, and any active Sprint Milestone:
     ```bash
     gh issue list --state open --limit 100 --json number,title,labels | jq -r '
       .[] |
       select(([.labels[].name] | index("priority:P0")) or (.title | startswith("[Incident]:")) or (.title | startswith("[Bug]:"))) |
       "#\(.number)\t\([.labels[].name] | join(", "))\t\(.title)"
     '
     gh release list --limit 5
     gh api 'repos/{owner}/{repo}/milestones?state=open' --jq '.[0] | {number, title}'
     ```

2. **Checkpoint 1 — Session Kickoff & Artifact Preview (STOP & wait)**
   Present current Maintenance status and a short overview before modifying files or creating issues:
   - **Local files in scope:** `<project>/lifecycle/maintenance.md` (created from [maintenance-template.md](./resources/maintenance-template.md) if absent), and `<project>/lifecycle/status.md` (updated only if branching to `3. Iteration` or `6. Retirement`)
   - **GitHub updates in scope:** Approved maintenance upkeep (Issue Type `Task`) or `priority:P0` incident (Issue Type `Bug`) issues
   - **Out of scope today:** Unapproved refactors, publishing patch releases without `agile-release` confirmation, or `lifecycle/retirement.md`
   Ask which flow to run (**Flow A:** P0 Incident/Hotfix, **Flow B:** Routine Health & Upkeep Check, **Flow C:** Branch to next Iteration vs. Retirement) and gather details. **STOP here and wait for confirmation — do not write files or create issues yet.**

3. **Checkpoint 2 — Execute confirmed Maintenance flow (STOP & wait)**
   - **Flow A — Production Incident / `priority:P0` Hotfix:**
     1. Log or inspect the confirmed incident on GitHub (Issue Type `Bug`, `--label "priority:P0,status:backlog"`).
     2. Check whether a Sprint Milestone is actively open (`wip_limit` and mid-sprint scope protection apply): if active, swap out an unstarted sprint issue of equal/greater points (`gh issue edit <old> --remove-milestone`) or confirm an explicit developer override before adding `status:in-progress`.
     3. Fix the root cause, verify a regression test passes, close the issue per DoD (`status:in-progress,status:in-review` stripped), and append a summary row to **Incident Log Summary** in `lifecycle/maintenance.md`.
     4. **STOP** and ask before handing off to `agile-release` in the next turn to ship a patch release (`vX.Y.Z+1`).
   - **Flow B — Routine Health, Security & Upkeep Check:**
     1. Review health checks, logs, backups, and dependency updates in `lifecycle/maintenance.md` (creating it from [maintenance-template.md](./resources/maintenance-template.md) if absent).
     2. Create only developer-approved non-urgent upkeep tasks as unmilestoned `status:backlog` GitHub Issues (Issue Type `Task`, `gh issue create ...`).
   - **Flow C — Lifecycle Branching Assessment:**
     Summarize readiness to either start a new Iteration cycle (`3. Iteration`) or move to End-of-Life (`6. Retirement`) and **STOP** for explicit decision confirmation before editing `<project>/lifecycle/status.md`.

4. **Checkpoint 3 — Lifecycle Branching (only if confirmed)**
   - **Next Iteration cycle:** Increment `active_cycle`, set the new `target_release`, and update `<project>/lifecycle/status.md` to `3. Iteration`, then point to `scrum-backlog-grooming` / `scrum-sprint-planning`.
   - **End-of-Life:** Update `<project>/lifecycle/status.md` to `6. Retirement` and point to `agile-retirement`.
   Remind the user to commit updates with `lifecycle: update maintenance log` (or `lifecycle: transition to <Stage>`).
