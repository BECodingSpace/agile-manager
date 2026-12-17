# Solo Developer Estimation & Story Splitting Guide

Story points measure **relative effort + uncertainty + testing complexity** for one developer, not strict clock hours.

## Modified Fibonacci Scale (GitHub "Estimate" Field: `1` – `8`)

| Estimate | Relative Size | Typical Solo Scope | Characteristics |
| :--- | :--- | :--- | :--- |
| `1` | Trivial | < 2 hours | Well-understood change, 1–2 files, straightforward verification |
| `2` | Small | ~Half day | Clear path, minor test or doc updates, low uncertainty |
| `3` | Medium | ~1 focused day | Multiple components/files, unit/integration checks needed |
| `5` | Large | 2–3 days | Significant feature or refactor, several edge cases to verify |
| `8` | Very Large | 3–5 days (max sprintable) | High complexity; **split if possible** before pulling into a sprint |
| `> 8` | Too Big | Over half a sprint | **Must be split** into smaller stories before entering `Sprint backlog` (Sprint Planning) |

## Spike Rules (Issue Type `Task`, `[Spike]:` prefix)

Use a timeboxed **Spike** when technical uncertainty prevents reliable estimation:
- Set an explicit timebox in the issue body (commonly 2 hours or 0.5–1 day).
- Size the spike as `Estimate = 1` or `2`.
- Acceptance Criteria for a spike should name the **decision or prototype output** (e.g., documented recommendation + follow-up implementation stories created), not production polish.

## Story-Splitting Heuristics (When > 8 Points)

1. **Vertical slice (happy path first):** Ship end-to-end minimal flow (`Estimate = 3`) in one issue; split validation, edge cases, or formatting into follow-up stories.
2. **Separate research from build:** Extract unknowns into a timeboxed spike (Issue Type `Task` with `[Spike]:` prefix, `Estimate = 1`–`2`) and keep implementation in a follow-up `Story`.
3. **Split by workflow step or I/O boundary:** e.g., data ingestion/parsing (`Estimate = 3`) vs. transformation/analysis (`Estimate = 3`) vs. CLI/report output (`Estimate = 2`).
4. **Split CRUD or operations:** Create/read first, update/delete or bulk operations second.
5. **Defer optimization:** Make it correct and tested first; put caching/performance tuning in a separate `priority:P2` issue.
