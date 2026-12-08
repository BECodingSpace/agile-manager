---
name: agile-concept
description: >-
  Facilitates Stage 1 (Concept) of the Agile Development Lifecycle for a solo
  developer: product vision, problem framing, value hypothesis, feasibility
  spikes on GitHub Issues, and Go/No-Go gate review. Use when starting a new
  project or evaluating a major new product direction.
---

# Stage 1: Concept

Clarifies *what* is worth building and *why* before investing architecture or sprint effort. Works **interactively in checkpoints** — never drafts files or transitions stages without developer confirmation.

## Procedure

1. **Read-only context check (do not write files yet)**
   - Read `lifecycle/status.md` and `lifecycle/concept.md` (if it already exists).
   - Optionally check existing `stage:concept` issues:
     ```bash
     gh issue list --state all --label "stage:concept" --limit 50 \
       --json number,title,state,labels
     ```

2. **Checkpoint 1 — Session Kickoff & Artifact Preview (STOP & wait)**
   Present a short overview before asking discovery questions or editing anything:
   - **Local files in scope:** `lifecycle/concept.md` (created from [concept-template.md](./resources/concept-template.md) / updated after Q&A) and `lifecycle/status.md` (updated only after an explicit Go/No-Go decision)
   - **GitHub updates (optional):** Timeboxed `type:spike,stage:concept` issues only if technical unknowns need investigation
   - **Out of scope today:** `lifecycle/inception.md`, ADRs, backlog user stories, Sprint Milestones, or later-stage docs
   Ask the developer to confirm the scope (or skip any artifact), and ask the first batch of concise discovery questions (problem, target user, value hypothesis, non-goals, success metrics, key risks). **STOP here and wait for their reply — do not write files yet.**

3. **Checkpoint 2 — Draft `lifecycle/concept.md` from user answers (STOP & wait)**
   - Using [concept-template.md](./resources/concept-template.md) (if creating for the first time), write/update **only** `lifecycle/concept.md` with the developer's confirmed answers (leaving Go/No-Go as `Pending` unless explicitly decided).
   - Summarize what was written, flag any unresolved technical unknowns, and ask:
     1. Would you like to adjust anything in `lifecycle/concept.md`?
     2. Should I create any `type:spike,stage:concept` GitHub Issues for open unknowns?
     3. Are you ready to record a **Go / No-Go / Pivot** decision?
   **STOP and wait for confirmation** before creating GitHub Issues or updating `lifecycle/status.md`.

4. **Checkpoint 3 — Optional feasibility spikes (only if confirmed)**
   Create only the specific spikes the developer approved:
   ```bash
   gh issue create --title "[Spike]: <research question>" \
     --body "Timebox: <e.g., 2 hours>. Deliverable: findings recorded in issue comment and lifecycle/concept.md." \
     --label "type:spike,stage:concept,priority:P1,status:backlog"
   ```
   **STOP and wait for confirmation** before recording Go/No-Go or updating `lifecycle/status.md`.

5. **Checkpoint 4 — Stage 1 Go / No-Go gate (only if confirmed)**
   - Review Stage 1 exit criteria in `lifecycle/status.md` with the developer.
   - Record the explicit **Go / No-Go / Pivot** decision in `lifecycle/concept.md`.
   - Only when the developer explicitly approves transitioning to Stage 2, update `lifecycle/status.md` to `2. Inception`, remind them to commit with `lifecycle: complete Concept brief`, and offer to start `agile-inception` in the next turn.
