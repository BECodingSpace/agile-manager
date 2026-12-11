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

### Built-in GitHub Issue Fields (Type & Estimate)

- **Type:** Tracked in GitHub Issues' built-in **"Type"** field using `Epic`, `Feature`, `Story`, `Task`, or `Bug` (GitHub's default `Task`, `Bug`, `Feature` plus custom `Epic` and `Story`; use `Task` with a `[Chore]:` or `[Spike]:` title prefix for chores and timeboxed spikes).
- **Estimate:** Story points (`1`, `2`, `3`, `5`, `8` on the modified Fibonacci scale) are tracked in GitHub Issues' built-in **"Estimate"** field rather than labels. Split any item estimated above `8`.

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
- [ ] Estimated in the GitHub Issues "Estimate" field (`1`, `2`, `3`, `5`, or `8`); spikes specify an explicit timebox
- [ ] Known dependencies or external blockers are identified (and not blocking start)
- [ ] Assigned a GitHub Issue "Type" (`Epic`, `Feature`, `Story`, `Task`, or `Bug`) and one `priority:P0..P3` label

## Definition of Done (DoD)

An issue may only be closed (`gh issue close`) and counted toward sprint velocity when all of the following hold:

### Core Solo Scrum Checks
- [ ] All Acceptance Criteria checkboxes on the GitHub Issue are verified and checked off
- [ ] Code/artifacts build cleanly and relevant automated tests or verification checks pass
- [ ] Changes are committed cleanly referencing `#<issue>` (or merged via PR with `Closes #<issue>`)
- [ ] Relevant documentation (`README.md`, comments, or guides) is updated if behavior changed
- [ ] Transient workflow labels (`status:in-progress`, `status:in-review`) are removed on close

### Project Quality Bar (`data-analysis-stock` — synced from `lifecycle/concept/definition-of-done.md`)
- [ ] **Financial math & adjusted prices:** Core stock metrics, buy-and-hold baselines, and trailing stop-loss simulations use Tiingo split/dividend-adjusted OHLC prices (`adjOpen`, `adjHigh`, `adjLow`, `adjClose`) and are spot-checked against known examples
- [ ] **Unit & ingestion tests:** Pure-Python `pytest` suites cover all metric formulas and trailing stop-loss/re-entry edge cases, plus mocked/fixture tests verifying ingestion idempotency (zero duplicate rows), proactive Tiingo rate-limit pacing, and continue-on-error logging
- [ ] **Lint, format & CI:** `ruff` lint/format checks and GitHub Actions CI pass cleanly on push/PR before deploying to Databricks
- [ ] **Resilient idempotent pipeline:** Ingestion handles missing data, market holidays, and API errors without halting midway, logs anomalies clearly to `bronze_ingestion_log`, respects Tiingo free-tier limits (`<= 48` symbols/batch within `50` unique symbols/hr), and persists Silver prices via idempotent `DELTA MERGE` on `(symbol, trade_date)`
- [ ] **Power BI DirectQuery smoke check:** Manual Power BI Desktop DirectQuery smoke check verifies expected rendering across relevant granularities (sectors, ETFs, individual stocks) for UI or Gold-schema changes
- [ ] **Docs & secrets hygiene:** Plain-language calculation formulas/assumptions, `README.md`, and Databricks scheduler / Tiingo quota / error-log operational notes are updated when behavior changes; secrets use Databricks Secrets or `.env` (`.env.example` updated, zero hardcoded credentials)
- [ ] **Release gate (`v0.1.0`):** Dashboard and unattended Databricks Workflow are deployed on free-tier infrastructure, and 3 consecutive clean unattended scheduled runs (via temporary daily verification schedule) complete with zero unhandled errors, rate-limit hits, or duplicate records before switching back to weekly and tagging `v0.1.0`
