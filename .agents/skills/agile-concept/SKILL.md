---
name: agile-concept
description: >-
  Facilitates Stage 1 (Concept) of the Agile Development Lifecycle with
  scale-adaptive checkpoints: scopes project size and complexity, produces
  modular local deliverables one at a time in lifecycle/concept/, treats
  feasibility spikes and Go/No-Go gates as complexity-dependent, and hands off
  to Stage 2 (agile-inception) for issue-tracker setup. Use when starting a new
  project, feature, or product direction.
---

# Stage 1: Concept

Clarifies *what* is worth building, *who* it is for, and *how large* the Stage 1 deliverables should be before investing in architecture or issue-tracker setup. Works **interactively in 3 checkpoints** — never drafts files without scope agreement, never generates multiple artifacts in one turn, and defers issue-tracker configuration (GitHub Issues & labels) to **Stage 2: Inception** (`agile-inception`).

## Procedure

1. **Read-only context check (do not write files yet)**
   - Identify the target project repository and check `<project>/lifecycle/status.md` (if present — never read or write project lifecycle status inside `agile-manager`) and what files (if any) already exist in `<project>/lifecycle/concept/`.
   - Do **not** run `gh issue` commands or create GitHub Issues during Stage 1 — configuring the issue tracker happens in **Stage 2: Inception** (`agile-inception`).

2. **Checkpoint 1 — Vision, Scope & Right-Sized Artifact Plan (STOP & wait)**
   - **1a. Project Discovery (plain text):** Ask concise questions to understand the project before proposing files:
     1. What is the problem?
     2. What do you want to solve?
     3. Who is this for?
     2. How large and complex is the project (team size, rough scope/timeline, technical or business risk)?
     3. Is there any existing context, constraint, or prior work to factor in?
     **STOP here and wait for their reply — do not draft artifacts yet.**
   - **1b. Session Artifact Summary (ask_question, is_multi-select: true):** Based on their answers, recommend a tailored list of files to create under `lifecycle/concept/`, scaled to project complexity:
     - **Small feature / internal tool / solo project:** `product-vision.md`, `definition-of-done.md`, `initial-backlog.md` *(feasibility spikes and Go/No-Go gate omitted by default unless requested)*
     - **Startup MVP / small team:** Small tier + `lean-canvas.md`, `user-personas.md`, `story-map.md`, `wireframes.md`, plus optional `feasibility-spikes.md` and/or `go-no-go.md` if technical or market uncertainty warrants them
     - **Enterprise / multi-team system:** Startup tier + `project-charter.md`, `risk-register.md`, `feasibility-spikes.md`, and `go-no-go.md`
   - **Out of scope for Stage 1:** Configuring the issue tracker (GitHub Issues & labels), architecture & ADRs, Sprint Milestones, or later-stage deliverables (deferred to **Stage 2: Inception** and beyond).
   - **STOP here and wait** for the user to confirm, add, remove, or reorder the session artifacts before drafting anything.

3. **Checkpoint 2 — Iterative One-at-a-Time Artifact Creation Loop (STOP at each step)**
   Work through the confirmed session artifacts **strictly one document at a time** — never create or edit multiple artifacts in a single turn. For the current artifact:
   1. **Ask:** Lay out concisely what information is needed from the user to produce `lifecycle/concept/<artifact>.md` (guided by its modular template below). **STOP and wait for their answers.**
   2. **Clarify:** If any answer contains ambiguity, gaps, or uncertainty, ask targeted clarifying follow-up questions before drafting (never silently guess or invent requirements). **STOP and wait.**
   3. **Draft & review:** Once all questions for this artifact are answered, create `lifecycle/concept/<artifact>.md` from its matching template in `./resources/` (or a clean bespoke structure if custom), present a brief summary, and ask the user to review it. **STOP and wait for feedback.**
   4. **Refine & advance:** Apply any requested edits until the user confirms they are satisfied with the document. Only then move to the next artifact in the list and repeat from step 1.
   *(When `feasibility-spikes.md` or `go-no-go.md` is included for medium/large projects, handle it inside this exact same one-at-a-time loop in `lifecycle/concept/` without creating GitHub Issues.)*

4. **Checkpoint 3 — Project Summary, Final Q&A & Session Handoff (STOP & wait)**
   - Once all scoped artifacts in `<project>/lifecycle/concept/` are approved, give a concise summary of what you understand the user's project is about based on everything created in the session.
   - Ask if the user has any other questions about what was made today (and ask whether to initialize/update `<project>/lifecycle/status.md` from `.agents/skills/agile-lifecycle/resources/status-template.md` if absent to record Stage 1 readiness for `2. Inception`; only create or edit `<project>/lifecycle/status.md` if explicitly confirmed, and never inside `agile-manager`).
   - Once the user has no further questions, end the session cleanly and tell them they can start the next stage (**Stage 2: Inception** / `agile-inception`) in a new conversation.

## Modular Template Reference

| Project Tier / Trigger | Template (`./resources/`) | Output (`lifecycle/concept/`) |
| :--- | :--- | :--- |
| **Core / Small** | [product-vision-template.md](./resources/product-vision-template.md) | `product-vision.md` |
| **Core / Small** | [definition-of-done-template.md](./resources/definition-of-done-template.md) | `definition-of-done.md` |
| **Core / Small** | [initial-backlog-template.md](./resources/initial-backlog-template.md) | `initial-backlog.md` |
| **Startup / Small Team** | [lean-canvas-template.md](./resources/lean-canvas-template.md) | `lean-canvas.md` |
| **Startup / Small Team** | [user-personas-template.md](./resources/user-personas-template.md) | `user-personas.md` |
| **Startup / Small Team** | [story-map-template.md](./resources/story-map-template.md) | `story-map.md` |
| **Startup / Small Team** | [wireframes-template.md](./resources/wireframes-template.md) | `wireframes.md` |
| **Enterprise / Multi-Team** | [project-charter-template.md](./resources/project-charter-template.md) | `project-charter.md` |
| **Enterprise / Multi-Team** | [risk-register-template.md](./resources/risk-register-template.md) | `risk-register.md` |
| **Complexity-Dependent** | [feasibility-spikes-template.md](./resources/feasibility-spikes-template.md) | `feasibility-spikes.md` |
| **Complexity-Dependent** | [go-no-go-template.md](./resources/go-no-go-template.md) | `go-no-go.md` |
