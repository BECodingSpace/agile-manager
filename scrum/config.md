# Solo Scrum Configuration & Working Agreements

This file defines the active Scrum parameters, label taxonomy, Milestone format, Definition of Ready (DoR), and Definition of Done (DoD) for this project. Solo Scrum governs **Stage 3: Iteration** within the 6-stage Agile Development Lifecycle tracked per project in `<project>/lifecycle/status.md` (template: [status-template.md](../.agents/skills/agile-lifecycle/resources/status-template.md)). Update these agreements during retrospectives whenever the team-of-one workflow needs adjustment.

## Sprint & Capacity Parameters

```yaml
sprint_length_days: 14          # 2-week classic sprints (10 working days, Mon–Fri)
sprint_naming: "Sprint N"       # GitHub Milestone title format (e.g., Sprint 1)
initial_capacity_points: 13     # Baseline until >= 1 completed sprint exists in scrum/velocity.md
wip_limit: 2                    # Max concurrent open issues labeled `status:in-progress`
story_point_scale: [1, 2, 3, 5, 8]  # Modified Fibonacci; split any issue > 8 points
```

## GitHub Label Taxonomy

Provisioned idempotently via [scripts/gh-scrum-setup.sh](../scripts/gh-scrum-setup.sh).

### Mutually Exclusive Groups

| Group | Labels | Meaning |
| :--- | :--- | :--- |
| **Status** | `status:inbox` | Raw unrefined idea awaiting triage |
| | `status:backlog` | Triaged item not yet meeting Definition of Ready |
| | `status:ready` | Refined, estimated (`<= 8` pts), ready for Sprint Planning |
| | `status:in-progress` | Actively in work (counted against `wip_limit`) |
| | `status:in-review` | Implementation complete; awaiting PR merge or DoD check |
| **Priority** | `priority:P0` | Critical / urgent |
| | `priority:P1` | High |
| | `priority:P2` | Normal / medium |
| | `priority:P3` | Low / nice-to-have |
| **Type** | `type:story` | User-facing feature or capability |
| | `type:bug` | Defect or broken behavior |
| | `type:chore` | Maintenance, refactoring, or infrastructure task |
| | `type:spike` | Timeboxed technical research or investigation |
| **Story Points** | `pts:1` | Trivial (< 2 hours) |
| | `pts:2` | Small (~half day) |
| | `pts:3` | Medium (~1 day) |
| | `pts:5` | Large (2–3 days) |
| | `pts:8` | Very large (max sprintable size; consider splitting) |
| **Stage (optional)** | `stage:concept` | Stage 1 (Concept): discovery, vision, or feasibility spike |
| | `stage:inception` | Stage 2 (Inception): architecture, environment setup, or MVP seeding |
| | `stage:iteration` | Stage 3 (Iteration): sprint work (optional when already in a Sprint Milestone) |
| | `stage:release` | Stage 4 (Release): QA hardening, packaging, or deployment task |
| | `stage:maintenance` | Stage 5 (Maintenance): ops, monitoring, upkeep, or production hotfix |
| | `stage:retirement` | Stage 6 (Retirement): deprecation, migration, or decommissioning |

### Additive Flags

| Label | Meaning |
| :--- | :--- |
| `blocked` | Blocked by an external dependency or unresolved question |
| `carryover` | Carried over from a previous sprint Milestone |

## GitHub Milestone Description Convention

Every Sprint Milestone uses `due_on` for the sprint end date (`YYYY-MM-DDT23:59:59Z`) and stores structured metadata in its `description`:

```text
Goal: <one-sentence Sprint Goal>
Start: YYYY-MM-DD
Capacity: <N> pts
```

## Definition of Ready (DoR)

An issue may only receive `status:ready` and enter a Sprint Milestone when all of the following hold:

- [ ] Clear goal or user value is described in the issue body
- [ ] Concrete, testable Acceptance Criteria checkboxes are written
- [ ] Estimated with one `pts:*` label (`1`, `2`, `3`, `5`, or `8`); spikes specify an explicit timebox
- [ ] Known dependencies or external blockers are identified (and not blocking start)
- [ ] Assigned one `type:*` label and one `priority:P0..P3` label

## Definition of Done (DoD)

An issue may only be closed (`gh issue close`) and counted toward sprint velocity when all of the following hold:

- [ ] All Acceptance Criteria checkboxes on the GitHub Issue are verified and checked off
- [ ] Code/artifacts build cleanly and relevant automated tests or verification checks pass
- [ ] Changes are committed cleanly referencing `#<issue>` (or merged via PR with `Closes #<issue>`)
- [ ] Relevant documentation (`README.md`, comments, or guides) is updated if behavior changed
- [ ] Transient workflow labels (`status:in-progress`, `status:in-review`, `blocked`) are removed on close
