---
name: agile-retirement
description: >-
  Facilitates Stage 6 (Retirement) of the Agile Development Lifecycle:
  end-of-life evaluation, deprecation timeline, user/data migration,
  infrastructure and secret teardown, GitHub repository archival checks, and
  final post-mortem. Use when sunsetting or archiving a project.
---

# Stage 6: Retirement

Decommissions a mature or superseded project cleanly: ensures data is exported, secrets and infrastructure are torn down, remaining GitHub work is closed, and lessons learned are preserved. Works **interactively in checkpoints** — never drafts files, creates issues, or archives the repo without explicit confirmation.

## Procedure

1. **Read-only context & open GitHub work audit (do not write files yet)**
   - Identify the target project repository and read `<project>/lifecycle/status.md` (never track project status inside `agile-manager`; if absent, initialize from `.agents/skills/agile-lifecycle/resources/status-template.md` only upon confirmation), `<project>/lifecycle/maintenance.md` (if present), and `<project>/lifecycle/retirement.md` (if present).
   - Inspect all remaining open GitHub Issues and Milestones:
     ```bash
     gh issue list --state open --limit 100 --json number,title,labels
     gh api 'repos/{owner}/{repo}/milestones?state=open' --jq '.[] | {number, title}'
     ```

2. **Checkpoint 1 — Session Kickoff & Artifact Preview (STOP & wait)**
   Present open work findings and a short overview before editing anything:
   - **Local files in scope:** `<project>/lifecycle/retirement.md` (created from [retirement-template.md](./resources/retirement-template.md) if absent), EOL banner in `README.md`, and `<project>/lifecycle/status.md` (at gate close)
   - **GitHub updates in scope:** Approved `[Retirement]:` teardown issues; `gh repo archive` (only after explicit confirmation)
   - **Out of scope today:** New feature work or active sprints
   Confirm scope and ask for the EOL trigger, final supported version (`vX.Y.Z`), and target sunset/archive date. **STOP here and wait for confirmation — do not write files yet.**

3. **Checkpoint 2 — Draft `lifecycle/retirement.md` & propose teardown issues (STOP & wait)**
   - Using [retirement-template.md](./resources/retirement-template.md) (if creating for the first time), write/update `lifecycle/retirement.md` with the developer's EOL rationale and deprecation timeline.
   - Propose concrete migration, backup, credential revocation, and hosting teardown tasks as `[Retirement]:` GitHub Issues (Issue Type `Task`).
   **STOP and wait for confirmation** before creating GitHub Issues or updating `README.md`.

4. **Checkpoint 3 — Create approved teardown issues & verify prerequisites (STOP & wait)**
   Create only developer-approved teardown issues:
   ```bash
   gh issue create --title "[Retirement]: <migration or teardown task>" \
     --label "priority:P1,status:backlog"
   ```
   (Set Issue Type to `Task`.)
   Once teardown work completes, verify all `[Retirement]:` issues and open Milestones are closed and backups/migrations are confirmed in `lifecycle/retirement.md`. **STOP and wait for explicit archival confirmation** before editing `README.md` or archiving the repository.

5. **Checkpoint 4 — Final Archival (only if confirmed)**
   - Add an **Archived / End-of-Life** notice to `README.md` (with replacement links if any) and record final lessons learned in `lifecycle/retirement.md`.
   - Check off Stage 6 exit criteria in `<project>/lifecycle/status.md` and remind the user to commit with `lifecycle: complete Retirement plan`.
   - Only when the developer explicitly confirms archiving the GitHub repository (after final commit/push), run:
     ```bash
     gh repo archive
     ```
     Never run `gh repo archive` without explicit developer confirmation.
