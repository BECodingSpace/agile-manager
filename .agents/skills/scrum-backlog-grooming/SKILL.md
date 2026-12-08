---
name: scrum-backlog-grooming
description: >-
  Guides solo-developer backlog refinement on GitHub Issues. Use when the user
  wants to groom or triage the backlog, capture new ideas, clarify acceptance
  criteria, split oversized stories, estimate story points, prioritize issues,
  or verify Definition of Ready.
---

# Backlog Grooming

Refines, estimates, splits, and prioritizes unmilestoned GitHub Issues so upcoming Sprint Planning draws from a clean pool of `status:ready` work.

## Procedure

1. **Load working agreements**
   Read `scrum/config.md` for the Definition of Ready (DoR), point scale (`1, 2, 3, 5, 8`), and mutually exclusive label groups.

2. **Inspect the current backlog on GitHub**
   Fetch open issues that are not yet assigned to a Sprint Milestone:
   ```bash
   gh issue list --state open --search "no:milestone" --limit 100 \
     --json number,title,labels,url | jq -r '
       .[] |
       ([.labels[].name] | sort | join(", ")) as $lbls |
       "#\(.number)\t[\($lbls)]\t\(.title)"
     '
   ```
   Summarize the backlog grouped by `status:ready`, `status:backlog`, `status:inbox`, and **unlabeled/incomplete** items (missing `type:*`, `priority:*`, or `pts:*`), including total `status:ready` points.

3. **Capture new items (if requested)**
   Create new issues directly on GitHub rather than local Markdown files. For raw unrefined ideas:
   ```bash
   gh issue create --title "<concise title>" --body "<context>" --label "status:inbox"
   ```
   For structured stories, bugs, or chores/spikes, follow the sections in `.github/ISSUE_TEMPLATE/`.

4. **Triage and refine to Definition of Ready**
   Work through `status:inbox` and `status:backlog` items with the developer:
   - Clarify user value, edge cases, and non-goals.
   - Write concrete, checkable **Acceptance Criteria** (`- [ ] ...`) in the issue body (`gh issue edit <N> --body-file ...`).
   - Assign `type:*` (`type:story`, `type:bug`, `type:chore`, or `type:spike`) and `priority:P0..P3`.
   - Consult [estimation-guide.md](./references/estimation-guide.md) to agree on story points (`pts:1`, `pts:2`, `pts:3`, `pts:5`, or `pts:8`).
   - **Enforce splitting:** If an item is estimated above `8` points (or mixes unrelated deliverables), split it into 2+ smaller independent issues before marking any of them `status:ready`. Optionally link them as sub-issues (`gh issue edit <parent> --add-sub-issue <child1>,<child2>`) or close the oversized umbrella issue after creating its children.

5. **Update labels cleanly**
   Always remove old mutually exclusive labels in the same group when applying new ones:
   ```bash
   gh issue edit <N> \
     --remove-label "status:inbox,status:backlog" \
     --add-label "type:story,priority:P1,pts:3,status:ready"
   ```

6. **Validate Definition of Ready**
   Re-query `status:ready` backlog issues and verify each has exactly one `status:*`, `priority:*`, `type:*`, and `pts:*` label:
   ```bash
   gh issue list --state open --label "status:ready" --search "no:milestone" --limit 100 \
     --json number,title,labels | jq '
       map({
         number,
         title,
         status: [.labels[].name | select(startswith("status:"))],
         priority: [.labels[].name | select(startswith("priority:"))],
         type: [.labels[].name | select(startswith("type:"))],
         pts: [.labels[].name | select(startswith("pts:"))]
       })
     '
   ```
   Report any missing or duplicate labels and fix them before finishing.
