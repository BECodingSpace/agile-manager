---
name: agile-release
description: >-
  Facilitates Stage 4 (Release) of the Agile Development Lifecycle: release
  readiness audit, QA hardening checks, release record generation, annotated
  tagging, GitHub Release creation, and operational handoff. Use when preparing,
  verifying, or publishing a versioned release or Stage 5 patch hotfix.
---

# Stage 4: Release

Coordinates the final hardening, verification, documentation, and publishing of a tested increment into production using GitHub Releases and `lifecycle/releases/vX.Y.Z.md`. Works **interactively in checkpoints** — never drafts release files, tags commits, or publishes releases without confirmation.

## Procedure

1. **Read-only release & readiness audit (do not write files yet)**
   - Identify the target project repository and read `<project>/lifecycle/status.md` (never track project status inside `agile-manager`; if absent, initialize from `.agents/skills/agile-lifecycle/resources/status-template.md` only upon confirmation), `scrum/config.md`, `scrum/velocity.md`, and `<project>/lifecycle/maintenance.md` (if present).
   - Inspect Milestones, releases, tags, open blockers (`priority:P0` or `stage:release`), and working tree status:
     ```bash
     gh api 'repos/{owner}/{repo}/milestones?state=all' \
       --jq '[.[] | {number, title, state, open_issues, closed_issues, due_on}]'
     gh release list --limit 5
     git tag --sort=-v:refname | head -n 5
     gh issue list --state open --limit 100 --json number,title,labels | jq -r '
       .[] |
       select(([.labels[].name] | index("priority:P0")) or ([.labels[].name] | index("stage:release"))) |
       "#\(.number)\t\([.labels[].name] | join(", "))\t\(.title)"
     '
     git status --short
     ```

2. **Checkpoint 1 — Session Kickoff & Artifact Preview (STOP & wait)**
   Present the readiness findings and a short overview before editing anything or running releases:
   - **Local files in scope:** `<project>/lifecycle/releases/vX.Y.Z.md` (created from [release-record-template.md](./resources/release-record-template.md)), ops/rollback updates in `<project>/lifecycle/maintenance.md` (created from `.agents/skills/agile-maintenance/resources/maintenance-template.md` if absent), and `<project>/lifecycle/status.md` (at gate close)
   - **GitHub updates in scope:** Optional `stage:release` checklist issue (matching `.github/ISSUE_TEMPLATE/release-checklist.yml`); Git tag + `gh release create` (only after explicit publish confirmation)
   - **Out of scope today:** New feature stories, next sprint creation, or `lifecycle/retirement.md`
   Confirm the target Semantic Version (`vX.Y.Z`), included Milestones/commits, and whether to create a `stage:release` checklist issue. **STOP here and wait for confirmation — do not write files, create issues, or tag yet.**

3. **Checkpoint 2 — Verify build/tests & draft `lifecycle/releases/vX.Y.Z.md` (STOP & wait)**
   - Run the project's build/test/verification commands and report observed results.
   - Collect merged commits/issues since the last tag (`git log <last-tag>..HEAD --oneline` if a previous tag exists) and draft `lifecycle/releases/vX.Y.Z.md` from [release-record-template.md](./resources/release-record-template.md).
   - Create a `stage:release` checklist issue only if the developer approved one in Checkpoint 1.
   - Summarize verification output and release notes, and ask for **explicit confirmation** before tagging or publishing `vX.Y.Z`. **STOP here and wait — never publish or push tags without explicit approval.**

4. **Checkpoint 3 — Publish GitHub Release & Handoff (only if confirmed)**
   - Confirm `lifecycle/releases/vX.Y.Z.md` and release docs (`README.md`) are committed cleanly, then create and verify the GitHub Release:
     ```bash
     gh release create vX.Y.Z --title "vX.Y.Z" --notes-file lifecycle/releases/vX.Y.Z.md
     gh release view vX.Y.Z
     ```
   - Verify DoD and close any open `stage:release` issues (`gh issue edit <N> --remove-label "status:in-progress,status:in-review,blocked"` then `gh issue close <N>`).
   - Update `lifecycle/maintenance.md` (if confirmed) with production version, health checks, or changed rollback steps.
   - Audit Stage 4 exit criteria in `<project>/lifecycle/status.md`, ask whether to transition to `5. Maintenance` (`agile-maintenance`) or start a new `3. Iteration` cycle (`scrum-sprint-planning`), and update `<project>/lifecycle/status.md` only per the developer's explicit choice. Remind them to commit with `lifecycle: record release vX.Y.Z`.
