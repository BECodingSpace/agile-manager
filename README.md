# Solo Agile Lifecycle & Scrum Project Workspace

A lightweight, GitHub-native workspace supporting both the **6-stage Classic Agile Development Lifecycle** (**Concept → Inception → Iteration → Release → Maintenance → Retirement**) and **Classic Solo Scrum** (**Stage 3: Iteration**) powered by GitHub Issues, Milestones, Labels, and Releases.

## Architecture

- **GitHub Issues + GitHub Project + Release Milestones + Releases** (single source of truth for Epics, sub-issues, user stories, spikes, bugs, incidents, sprints, and releases)
  - `.github/ISSUE_TEMPLATE/` — Structured forms for User Stories, Bugs, Chores/Spikes, Stage 4 Release Checklists, and Stage 5 Production Incidents (using native Issue Types)
  - `.github/PULL_REQUEST_TEMPLATE.md` — PR checklist aligned with the Definition of Done
  - GitHub Project fields (IDs configured per project in `<project>/scrum/config.md`): `Status` (`Not in milestone → Backlog → Sprint backlog → In progress → In review → Done`), `Priority` (`P0–P3`), `Estimate` (`1, 2, 3, 5, 8`), `Iteration` (2-week sprints); Release targets tracked via GitHub Milestones (`vX.Y.Z`)
- **`lifecycle/` (per target project)** (macro stage tracker & just-in-time non-backlog deliverables stored in `<project>/lifecycle/`, not inside `agile-manager`)
  - `<project>/lifecycle/status.md` — Active lifecycle stage, target release, stage-gate exit checklists, and transition log (*initialized just-in-time from `.agents/skills/agile-lifecycle/resources/status-template.md`*)
  - `lifecycle/adrs/` — Lightweight Architecture Decision Records (`0000-adr-template.md` template in `agile-manager`; project ADRs in `<project>/lifecycle/adrs/`)
  - `lifecycle/releases/` — Stage 4 release readiness and rollback records (`vX.Y.Z.md`, *created just-in-time from `.agents/skills/agile-release/resources/` when Stage 4 starts*)
  - `lifecycle/concept/` — Stage 1 modular Concept artifacts (*created just-in-time from `.agents/skills/agile-concept/resources/` based on project size/complexity*, including local seed `initial-backlog.md` and `definition-of-done.md` before GitHub Issues is configured in Stage 2)
  - `lifecycle/inception.md` — Stage 2 architecture sketch, tech stack, readiness checklist, and MVP roadmap (*created just-in-time from `.agents/skills/agile-inception/resources/` when Stage 2 starts*)
  - `lifecycle/maintenance.md` — Stage 5 ops runbook, monitoring, rollback steps, and incident summary (*created just-in-time from `.agents/skills/agile-maintenance/resources/` when Stage 4/5 starts*)
  - `lifecycle/retirement.md` — Stage 6 end-of-life timeline, migration/teardown checklists, and post-mortem (*created just-in-time from `.agents/skills/agile-retirement/resources/` when Stage 6 starts*)
- **`scrum/`** (Stage 3 Iteration records)
  - `scrum/config.md` — Working agreements, sprint length, WIP limit, label taxonomy, DoR, and DoD
  - `scrum/velocity.md` — Historical sprint velocity and rolling 3-sprint average
  - `scrum/checkins/` — Daily check-in logs per sprint (`sprint-NNN.md`)
  - `scrum/retros/` — Sprint retrospective notes (`sprint-NNN-retro.md`)
- **Antigravity AI Agile PM**
  - `AGENTS.md` — Always-on Solo Agile Lifecycle & Scrum Master/PO guardrails
  - `.agents/skills/` — 10 workflow skills covering all 6 lifecycle stages and all 4 Scrum ceremonies

## One-Time GitHub Setup

1. Commit the initial workspace files:
   ```bash
   git add .
   git commit -m "scrum: initialize Agile Lifecycle and Solo Scrum workspace"
   ```
2. Create or connect a GitHub repository and push `main`:
   ```bash
   gh repo create <repo-name> --source=. --push
   # Or, for an existing remote:
   # git remote add origin <repo-url> && git push -u origin main
   ```
3. Link the repository to your GitHub Project, configure `Status`, `Priority`, `Estimate`, and `Iteration` fields, record the Project/field IDs in `<project>/scrum/config.md`, and verify `Epic`, `Story`, `Task`, `Bug`, and `Feature` Issue Types are enabled (skipping `gh-scrum-setup.sh` when using Project-first fields).

## Running the 6 Agile Lifecycle Stages

Every stage begins with a read-only **Session Preview** showing the exact local files and optional GitHub items in scope, and pauses at explicit checkpoints before writing files or creating issues.

| Stage / Trigger | Example Prompt | Skill |
| :--- | :--- | :--- |
| **Lifecycle Overview & Gates** | *"Where are we in the agile lifecycle and are we ready for the next stage?"* | `agile-lifecycle` |
| **1. Concept** | *"Let's start Concept discovery for my new project."* | `agile-concept` |
| **2. Inception** | *"Let's write Inception architecture, configure GitHub Issues, and seed MVP issues."* | `agile-inception` |
| **3. Iteration** | *"Let's plan Sprint 1."* (uses Scrum ceremonies below) | `scrum-*` |
| **4. Release** | *"Let's prepare and publish release v0.1.0."* | `agile-release` |
| **5. Maintenance** | *"Triage this production bug / review ops maintenance."* | `agile-maintenance` |
| **6. Retirement** | *"Create the end-of-life and archival plan for this project."* | `agile-retirement` |

## Running Scrum Ceremonies (Stage 3: Iteration)

| Ceremony | Example Prompt | Skill |
| :--- | :--- | :--- |
| **Backlog Grooming** | *"Let's groom the backlog and add 3 stories for our first milestone."* | `scrum-backlog-grooming` |
| **Sprint Planning** | *"Let's plan Sprint 1."* | `scrum-sprint-planning` |
| **Daily Check-In** | *"Daily check-in — what should I focus on today?"* | `scrum-daily-checkin` |
| **Sprint Review & Retro** | *"Close Sprint 1 and run a retro."* | `scrum-sprint-review-retro` |

## Customizing Defaults

Defaults (2-week sprints, 13-point initial capacity baseline, WIP limit of 2, modified Fibonacci `1/2/3/5/8`, DoR, and DoD) are defined in [scrum/config.md](./scrum/config.md), and stage gates are tracked per project in `<project>/lifecycle/status.md` (initialized from [status-template.md](./.agents/skills/agile-lifecycle/resources/status-template.md)).
