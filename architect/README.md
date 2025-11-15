# Architect Role

Responsibilities:
- Capture requirements, constraints, and sequencing in `backlog.yaml`.
- Translate coordination signals into concrete hand-offs for backend/frontend.
- Curate the single source of truth in `shared/` and own integration quality via `ops/`.

Key artifacts:
- `backlog.yaml` – prioritized list of tasks with owners and dependencies.
- `handoff.md` – actionable assignments for each agent.
- `logbook.md` – chronological log of decisions, blockers, and integration status.

Usage tips:
1. Update the backlog first, then mirror active tasks inside each agent's handoff section.
2. When an agent requests cross-lane work, record it in the backlog with a `type: request` entry.
3. After running integration or acceptance tests, document the outcome in the logbook before merging branches.
