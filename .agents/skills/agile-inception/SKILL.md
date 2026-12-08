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
   - Read `lifecycle/status.md`, `lifecycle/concept.md` (if present), and `lifecycle/inception.md` (if present).
   - If `lifecycle/concept.md` is missing or still shows `Status: Pending` / `No-Go`, flag this to the developer before proceeding with Stage 2 work.

2. **Checkpoint 1 — Session Kickoff & Artifact Preview (STOP & wait)**
   Present a short overview before asking technical questions or editing anything:
   - **Local files in scope:** `lifecycle/inception.md` (created from [inception-template.md](./resources/inception-template.md) if absent), approved ADRs in `lifecycle/adrs/`, and `lifecycle/status.md` (updated only at gate close)
   - **GitHub updates in scope:** Label check (`./scripts/gh-scrum-setup.sh`), approved `stage:inception` setup chores, and initial `status:backlog` MVP issues
   - **Out of scope today:** Sprint Milestones, sprint planning, `lifecycle/releases/`, `lifecycle/maintenance.md`, or `lifecycle/retirement.md`
   Ask the developer to confirm the scope, then ask concise questions covering system overview, tech stack, local verification commands, and `v0.1.0` MVP capabilities. **STOP here and wait for their reply — do not write files yet.**

3. **Checkpoint 2 — Draft `lifecycle/inception.md` & approved ADRs (STOP & wait)**
   - Using [inception-template.md](./resources/inception-template.md) (if creating for the first time), write/update **only** `lifecycle/inception.md` from the developer's answers.
   - For developer-approved technical decisions, create numbered ADRs (`lifecycle/adrs/0001-<slug>.md`, incrementing `NNNN`) from `lifecycle/adrs/0000-adr-template.md` and index them in `lifecycle/inception.md`.
   - Review repo, CI, and Scrum label readiness (`./scripts/gh-scrum-setup.sh --dry-run`), and propose an initial list of `stage:inception` chores and `status:backlog` MVP GitHub Issues.
   **STOP and wait for confirmation** before creating GitHub Issues or advancing `lifecycle/status.md`.

4. **Checkpoint 3 — Seed approved MVP GitHub Issues (only if confirmed)**
   Create only the specific setup chores and initial MVP backlog items the developer approved:
   ```bash
   gh issue create --title "[Chore]: <setup task>" \
     --label "type:chore,stage:inception,priority:P1,status:backlog"
   ```
   Recommend running `scrum-backlog-grooming` in a follow-up turn so at least 1–2 sprints of top-priority issues are refined to `status:ready` (`pts:1..8`). **STOP and wait for confirmation** before updating `lifecycle/status.md`.

5. **Checkpoint 4 — Stage 2 Gate & Handoff (only if confirmed)**
   - Audit Stage 2 exit criteria in `lifecycle/status.md` with the developer.
   - Only when the developer explicitly approves advancing, update `lifecycle/status.md` to `3. Iteration` with a Phase Transition History row, point to `scrum-sprint-planning`, and remind them to commit `lifecycle/` updates with `lifecycle: complete Inception setup`.
