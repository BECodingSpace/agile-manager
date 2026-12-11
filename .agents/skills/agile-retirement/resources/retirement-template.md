# Stage 6: Retirement & Decommissioning Plan

> **Lifecycle Stage:** `6. Retirement` | **Tracker:** [status.md](./status.md)

Safely sunset the project or release line: migrate users/data, clean up secrets and infrastructure, archive the repository, and preserve lessons learned.

## End-of-Life (EOL) Trigger & Decision

- **Decision Date:** YYYY-MM-DD
- **Final Supported Version:** `vX.Y.Z`
- **Sunset / Archive Date:** YYYY-MM-DD
- **Rationale:** <!-- Superseded by new system, problem solved, low ROI, or project concluded -->

## Deprecation Notice & Timeline

| Milestone | Target Date | Status | Notes |
| :--- | :--- | :--- | :--- |
| Feature freeze (`No new iterations`) | | Pending | |
| Deprecation notice published (`README.md` / release notes) | | Pending | |
| Read-only / migration window | | Pending | |
| Final teardown & GitHub repo archive | | Pending | |

> Track concrete retirement work items as GitHub Issues with Issue Type `Task` (and `[Retirement]:` title prefix).

## User & Data Migration Checklist

- [ ] Export/archive essential user data, datasets, or reports to durable storage
- [ ] Document migration path or replacement tool for any downstream users/consumers
- [ ] Verify backup checksums/restorability before deleting live storage

## Infrastructure, Secrets & Dependency Teardown

- [ ] Revoke/rotate API tokens, webhooks, deploy keys, and service credentials
- [ ] Shut down scheduled jobs, cloud resources, containers, or hosted endpoints
- [ ] Cancel paid subscriptions or external SaaS integrations

## Repository Archival Checklist

- [ ] Close all remaining open Sprint Milestones and `[Retirement]:` GitHub Issues
- [ ] Update [README.md](../README.md) with an **Archived / End-of-Life** banner and replacement links
- [ ] Tag final state (if applicable) and run `gh repo archive` (only with explicit developer confirmation)

## Final Post-Mortem & Lessons Learned

- **What Delivered the Most Value:**
  - 
- **What We Would Do Differently Next Time:**
  - 
- **Reusable Patterns / Assets Worth Keeping:**
  - 
