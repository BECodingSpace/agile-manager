# Agile Development Lifecycle Status

```yaml
current_stage: "1. Concept"
target_release: "v0.1.0"
last_updated: "2026-12-08"
active_cycle: 1
```

## Lifecycle Overview

```text
1. Concept ──▶ 2. Inception ──▶ 3. Iteration (Solo Scrum) ──▶ 4. Release ──▶ 5. Maintenance ──▶ 6. Retirement
                                        ▲                                           │
                                        └─────── Next release / feature cycle ──────┘
```

Solo Scrum (configured in [scrum/config.md](../scrum/config.md)) governs **Stage 3: Iteration**. All actionable backlog items, spikes, bugs, incidents, sprints, and releases live on GitHub Issues, Milestones, and GitHub Releases.

Stage deliverables (`lifecycle/concept.md`, `lifecycle/inception.md`, `lifecycle/releases/vX.Y.Z.md`, `lifecycle/maintenance.md`, `lifecycle/retirement.md`) are created **just-in-time** when their stage begins (from `.agents/skills/agile-*/resources/`), never pre-populated in advance.

## Stage-Gate Exit Checklists

### Stage 1: Concept
- [ ] Problem statement, target user, and value hypothesis documented in `lifecycle/concept.md`
- [ ] Non-goals, measurable success metrics, and key constraints/risks captured
- [ ] Critical feasibility unknowns triaged (or logged as `stage:concept` + `type:spike` GitHub Issues and resolved)
- [ ] Explicit **Go / No-Go** decision recorded in `lifecycle/concept.md`

### Stage 2: Inception
- [ ] System overview, tech stack, and initial `v0.1.0` roadmap documented in `lifecycle/inception.md`
- [ ] Key technical choices captured as ADRs under [adrs/](./adrs/0000-adr-template.md)
- [ ] Local dev environment, CI/verification checks, and GitHub Scrum labels (`./scripts/gh-scrum-setup.sh`) ready
- [ ] MVP backlog seeded on GitHub Issues with enough `status:ready` (`<= 8` pts) stories for Sprint 1

### Stage 3: Iteration (Solo Scrum)
- [ ] Planned sprint(s) for `target_release` completed cleanly via `scrum-sprint-review-retro`
- [ ] All release-critical acceptance criteria verified and sprint issues closed per DoD
- [ ] Velocity recorded in [scrum/velocity.md](../scrum/velocity.md) and no `priority:P0` blockers remain open

### Stage 4: Release
- [ ] Automated tests, build, and release hardening checks pass on a clean working tree
- [ ] Release record created under [releases/](./releases/.gitkeep) (`lifecycle/releases/vX.Y.Z.md`)
- [ ] Annotated Git tag and GitHub Release published (with developer confirmation) and smoke-tested
- [ ] Operational and rollback notes updated in `lifecycle/maintenance.md`

### Stage 5: Maintenance
- [ ] Production health checks, monitoring, and backup/rollback runbook active in `lifecycle/maintenance.md`
- [ ] Open `stage:maintenance` incidents/bugs triaged and patch releases shipped as needed
- [ ] Explicit cycle decision made: start next `3. Iteration` cycle OR transition to `6. Retirement`

### Stage 6: Retirement
- [ ] End-of-life rationale and deprecation timeline documented in `lifecycle/retirement.md`
- [ ] All `stage:retirement` migration, backup, and teardown GitHub Issues completed and closed
- [ ] Final post-mortem / lessons learned recorded and repository archived (if confirmed)

## Phase Transition History

| Date | From | To | Release / Notes |
| :--- | :--- | :--- | :--- |
| 2026-12-03 | — | 1. Concept | Initialized 6-stage Agile SDLC + Solo Scrum workspace |
