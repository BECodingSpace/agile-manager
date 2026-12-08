# Solo Developer Estimation & Story Splitting Guide

Story points measure **relative effort + uncertainty + testing complexity** for one developer, not strict clock hours.

## Modified Fibonacci Scale (`pts:1` – `pts:8`)

| Label | Relative Size | Typical Solo Scope | Characteristics |
| :--- | :--- | :--- | :--- |
| `pts:1` | Trivial | < 2 hours | Well-understood change, 1–2 files, straightforward verification |
| `pts:2` | Small | ~Half day | Clear path, minor test or doc updates, low uncertainty |
| `pts:3` | Medium | ~1 focused day | Multiple components/files, unit/integration checks needed |
| `pts:5` | Large | 2–3 days | Significant feature or refactor, several edge cases to verify |
| `pts:8` | Very Large | 3–5 days (max sprintable) | High complexity; **split if possible** before pulling into a sprint |
| `> 8` | Too Big | Over half a sprint | **Must be split** into smaller stories before entering `status:ready` |

## Spike Rules (`type:spike`)

Use a timeboxed **Spike** when technical uncertainty prevents reliable estimation:
- Set an explicit timebox in the issue body (commonly 2 hours or 0.5–1 day).
- Size the spike as `pts:1` or `pts:2`.
- Acceptance Criteria for a spike should name the **decision or prototype output** (e.g., documented recommendation + follow-up implementation stories created), not production polish.

## Story-Splitting Heuristics (When > 8 Points)

1. **Vertical slice (happy path first):** Ship end-to-end minimal flow (`pts:3`) in one issue; split validation, edge cases, or formatting into follow-up stories.
2. **Separate research from build:** Extract unknowns into a `type:spike` (`pts:1`–`2`) and keep implementation in a follow-up `type:story`.
3. **Split by workflow step or I/O boundary:** e.g., data ingestion/parsing (`pts:3`) vs. transformation/analysis (`pts:3`) vs. CLI/report output (`pts:2`).
4. **Split CRUD or operations:** Create/read first, update/delete or bulk operations second.
5. **Defer optimization:** Make it correct and tested first; put caching/performance tuning in a separate `priority:P2` issue.
