---
name: agile-inception
description: >-
  Facilitates Stage 2 (Inception) of the Agile Development Lifecycle: system
  architecture overview, lightweight ADRs, repo and label setup verification,
  MVP roadmap framing, and seeding initial GitHub backlog issues. Use when
  preparing a validated concept for Sprint 1.
---

# Stage 2: Inception

Establishes just enough architecture, technical decisions, tooling readiness, and MVP backlog clarity so **Stage 3: Iteration** (`scrum-sprint-planning`) can start Sprint 1 smoothly. Works **interactively in checkpoints** — never pre-fills files, seeds GitHub Issues, or advances stages without confirmation.

## Procedure

1. **Read-only prerequisite & context check (do not write files yet)**
   - Identify the target project repository and read `<project>/lifecycle/status.md` (if absent, note that lifecycle tracking is uninitialized and offer to initialize from `.agents/skills/agile-lifecycle/resources/status-template.md` upon confirmation — never read or write project status inside `agile-manager`), all Concept artifacts present in `<project>/lifecycle/concept/`, and `<project>/lifecycle/inception.md` (if present).
   - If `<project>/lifecycle/concept/` has no Concept artifacts, or if `<project>/lifecycle/concept/go-no-go.md` exists and still shows `Status: Pending` / `No-Go`, flag this to the developer before proceeding with Stage 2 work.

2. **Checkpoint 1 — Session Kickoff & Artifact Preview (STOP & wait)**
   Present a short overview before asking technical questions or editing anything:
   - **Local files in scope:** `<project>/lifecycle/inception.md` (created from [inception-template.md](./resources/inception-template.md) if absent), approved ADRs in `<project>/lifecycle/adrs/`, optional sync of `<project>/lifecycle/concept/definition-of-done.md` and GitHub Project field IDs into `<project>/scrum/config.md`, and `<project>/lifecycle/status.md` (updated only at gate close)
   - **GitHub updates in scope:** Issue tracker & GitHub Project setup check, Release Milestone creation (e.g., `vX.Y.Z`), approved setup chores, and initial `Backlog` MVP issues (with optional parent Epics) seeded from `lifecycle/concept/initial-backlog.md` (and any unresolved `lifecycle/concept/feasibility-spikes.md` items)
   - **Out of scope today:** Sprint Iterations, sprint planning, `lifecycle/releases/`, `lifecycle/maintenance.md`, or `lifecycle/retirement.md`
   Ask the developer to confirm the scope **STOP here and wait for their reply — do not write files yet. do not ask questions for creating the inception.md and ADR documents yet, that will be done in Checkpoint 2**

3. **Checkpoint 2 — Draft `lifecycle/inception.md` & approved ADRs (STOP & wait)**
   - Using [inception-template.md](./resources/inception-template.md) (if creating for the first time), write/update **only** `lifecycle/inception.md` from the developer's answers.
   - For developer-approved technical decisions, create numbered ADRs (`lifecycle/adrs/0001-<slug>.md`, incrementing `NNNN`) from `lifecycle/adrs/0000-adr-template.md` and index them in `lifecycle/inception.md`.
   - If `lifecycle/concept/definition-of-done.md` exists, compare it with `<project>/scrum/config.md` (initializing from `agile-manager/scrum/config.md` if needed) and propose any confirmed DoD updates.
   - Review repo, CI, and GitHub Project readiness, and propose an initial list of setup chores and `Backlog` MVP GitHub Issues (incorporating `lifecycle/concept/initial-backlog.md` and any open `feasibility-spikes.md` items).
   **STOP and wait for confirmation** before creating GitHub Issues or advancing `<project>/lifecycle/status.md`.

4. **Checkpoint 3 — Configure issue tracker & seed approved MVP GitHub Issues (only if confirmed)**
   Create only the specific setup chores and initial MVP backlog items the developer approved (setting native GitHub Issue Types `Epic` / `Story` / `Task`, adding items to the project's GitHub Project with `Status = Backlog` (and the initial Release Milestone) and `Priority = P1..P3` for MVP/current-milestone items, or `Status = Not in milestone` for post-MVP/future-release items, and linking child issues to Epics via `addSubIssue` if used). Record the GitHub Project & field IDs in `<project>/scrum/config.md`.
   Recommend running `scrum-backlog-grooming` in a follow-up turn so at least 1–2 sprints of top-priority issues are refined in `Backlog` to meet Definition of Ready (`Estimate <= 8`, `Priority`, native `Type`, and Acceptance Criteria). **STOP and wait for confirmation** before updating `<project>/lifecycle/status.md`.

5. **Checkpoint 4 — Stage 2 Gate & Handoff (only if confirmed)**
   - Audit Stage 2 exit criteria in `<project>/lifecycle/status.md` with the developer.
   - Only when the developer explicitly approves advancing, create (from `.agents/skills/agile-lifecycle/resources/status-template.md` if absent) or update `<project>/lifecycle/status.md` to `3. Iteration` with a Phase Transition History row, point to `scrum-sprint-planning`, and remind them to commit `lifecycle/` updates with `lifecycle: complete Inception setup`.
