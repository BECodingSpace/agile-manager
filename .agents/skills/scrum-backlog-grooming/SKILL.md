---
name: scrum-backlog-grooming
description: >-
  Guides backlog refinement on GitHub Issues. Use when the user
  wants to groom or triage the backlog, capture new ideas, clarify acceptance
  criteria, split oversized stories, estimate story points, prioritize issues,
  or verify Definition of Ready.
---

# Backlog Grooming

Refines, estimates, splits, and prioritizes GitHub Issues in the project's GitHub Project (`<project>/scrum/config.md`) so upcoming Sprint Planning draws from a clean pool of DoR-verified `Backlog` work for the current Release Milestone (while parking deferred/future items in `Not in milestone`).

## Procedure

1. **Load working agreements**
   Read `<project>/scrum/config.md` (falling back to `agile-manager/scrum/config.md`) for the GitHub Project node ID (`$PROJECT_ID`), field IDs (`Status`, `Priority`, `Estimate`, `Iteration`), Definition of Ready (DoR), point scale (`1, 2, 3, 5, 8`), and native Issue Types.

2. **Inspect the current backlog on the GitHub Project**
   Query the project (`$PROJECT_ID`) items via `gh api graphql` and list open issues not yet assigned to an active Sprint `Iteration`:
   ```bash
   gh api graphql -f query='query($pid: ID!) {
     node(id: $pid) {
       ... on ProjectV2 {
         items(first: 100) {
           nodes {
             id
             status: fieldValueByName(name: "Status") { ... on ProjectV2ItemFieldSingleSelectValue { name } }
             priority: fieldValueByName(name: "Priority") { ... on ProjectV2ItemFieldSingleSelectValue { name } }
             estimate: fieldValueByName(name: "Estimate") { ... on ProjectV2ItemFieldNumberValue { number } }
             iteration: fieldValueByName(name: "Iteration") { ... on ProjectV2ItemFieldIterationValue { title } }
             content { ... on Issue { number title state issueType { name } milestone { title } } }
           }
         }
       }
     }
   }' -f pid="$PROJECT_ID"
   ```
   Summarize open backlog items grouped by `Backlog` (DoR-complete vs. needs refinement) vs. `Not in milestone`, and highlight items missing `Priority`, `Estimate`, `Type`, or Acceptance Criteria, plus milestone/status mismatches (e.g., a `Backlog` item without the current Release Milestone, or a current-milestone item sitting in `Not in milestone`).

3. **Capture new items (if requested)**
   Create new issues directly on GitHub rather than local Markdown files, add them to the GitHub Project (`addProjectV2ItemById`), and set `Status = Backlog` (and assign the current Release Milestone) for current-milestone items, or `Status = Not in milestone` for deferred/future-release ideas. For structured stories, bugs, or chores/spikes, follow `.github/ISSUE_TEMPLATE/`.

4. **Triage and refine to Definition of Ready**
   Work through `Backlog` items with the developer:
   - Confirm milestone scope first: move items outside the current Release Milestone to `Status = Not in milestone` (clearing or reassigning the milestone); keep current-milestone items in `Status = Backlog`.
   - Clarify user value, edge cases, and non-goals.
   - Write concrete, checkable **Acceptance Criteria** (`- [ ] ...`) in the issue body (`gh issue edit <N> --body-file ...`).
   - Verify native GitHub Issue **Type** (`Epic`, `Feature`, `Story`, `Task`, or `Bug`; use `Task` with `[Spike]:` prefix for timeboxed spikes) and set GitHub Project **Priority** (`P0`–`P3`).
   - Consult [estimation-guide.md](./references/estimation-guide.md) to agree on story points (`1`, `2`, `3`, `5`, or `8`) and set GitHub Project **Estimate** via `updateProjectV2ItemFieldValue`.
   - **Enforce splitting:** If an item is estimated above `8` points (or mixes unrelated deliverables), split it into 2+ smaller independent issues before treating any of them as DoR-ready for Sprint Planning. Link child issues via `addSubIssue` if needed.

5. **Persist Project fields & milestone triage**
   Update `Priority`, `Estimate`, and **Status** (`Backlog` for current-milestone items, `Not in milestone` for deferred items, using option IDs from `<project>/scrum/config.md`) via `updateProjectV2ItemFieldValue`.

6. **Validate Definition of Ready**
   Re-query GitHub Project items where `Status == "Backlog"` and report which meet DoR (native `issueType`, `Priority` `P0`–`P3`, `Estimate` `1, 2, 3, 5, or 8`, and Acceptance Criteria checkboxes) vs. still need refinement. Also verify no `Not in milestone` item is assigned to an active Sprint `Iteration`. Fix gaps before finishing.
