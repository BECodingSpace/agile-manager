# Stage 5: Maintenance & Operations Runbook

> **Lifecycle Stage:** `5. Maintenance` | **Tracker:** [status.md](./status.md)

Keep shipped releases healthy, handle production incidents cleanly, and schedule routine upkeep without derailing active Scrum sprints.

## Production Overview & Environments

| Environment | URL / Target | Version / Branch | Notes |
| :--- | :--- | :--- | :--- |
| Production | | | |
| Staging / Local | | | |

## Health Checks & Monitoring

- **Smoke / Health Check Command or Endpoint:** <!-- e.g., curl /health or test suite -->
- **Key Signals to Watch:** <!-- Errors, latency, disk/quota usage, failing cron/CI jobs -->
- **Logs / Diagnostics Location:** <!-- Where to inspect runtime failures -->

## Backup, Recovery & Rollback Runbook

1. **Pre-change Backup / Snapshot:** <!-- How to back up state/data before risky changes -->
2. **Rollback Procedure:** <!-- Exact steps to revert to the previous GitHub Release tag `vX.Y.Z` -->
3. **Verification After Recovery:** <!-- Smoke test proving service is healthy again -->

## Support & Maintenance Cadence

- **Weekly / Bi-weekly:** Check open maintenance issues (Issue Type `Bug` / upkeep `Task`), CI status, and error logs.
- **Monthly:** Review dependency updates, security advisories, and technical debt items; log non-urgent work as unmilestoned `status:backlog` GitHub Issues (Issue Type `Task`).

## Hotfix Policy (`priority:P0`)

1. Capture urgent production defects using the **Production Incident / Hotfix** GitHub Issue template (Issue Type `Bug`, `priority:P0`).
2. If a Sprint Milestone is actively open, follow the [AGENTS.md](../AGENTS.md) mid-sprint swap rule (or explicitly log a WIP/scope override).
3. Fix root cause + add a regression test, verify DoD, and ship a patch release (`vX.Y.Z+1`) via `agile-release`.
4. Record the resolved incident summary below.

## Incident Log Summary

| Date | Issue # | Severity | Affected Release | Summary | Resolution / Patch |
| :--- | :--- | :--- | :--- | :--- | :--- |
| | | | | | |
