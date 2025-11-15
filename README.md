# Multi-Agent Template

Scaffold for architect, backend, and frontend agents working in parallel while staying out of each other's lanes.

## Directory layout
- `architect/` – backlog, supervision playbooks, hand-off notes.
- `backend-agent/` – backend implementation space and status notes.
- `frontend-agent/` – frontend implementation space and status notes.
- `shared/` – API contracts, data schemas, interface mocks; architect is source of truth.
- `ops/` – integration scripts, CI helpers, and deployment notes.
- `scripts/` – helper launchers so any CLI assistant (Codex, Claude, etc.) can operate with the correct working directory.

## Recommended workflow
1. Architect maintains `architect/backlog.yaml` and `architect/logbook.md`, recording assignments and cross-lane requests.
2. Architect assigns tasks by writing entries under each agent's `handoff.md`. Backend and frontend update their `status.md` as work progresses.
3. Agents read but do not modify other agents' directories (except through the architect). Shared assets changes flow through architect PRs.
4. Feature work happens on role-specific git branches (e.g., `architect/planning`, `backend/api-auth`, `frontend/profile-ui`).
5. Architect runs tests under `ops/` before merging and documents integration outcomes inside the logbook.

## Using CLI agents
Each role-specific script expects an `AGENT_CMD` environment variable pointing to the CLI assistant you want to run (e.g., `codex`, `claude`, `gpt-engine`). Example:

```bash
AGENT_CMD=codex ./scripts/architect-agent.sh --plan
AGENT_CMD="claude --some-flag" ./scripts/backend-agent.sh
```

The scripts export `ROLE_CONTEXT_DIR` so agents know where to focus. Adjust or replace these scripts to fit your tool of choice.

## Next steps
- Flesh out API contracts in `shared/api/openapi.yaml` and keep them versioned.
- Add CI tasks to `ops/` to enforce directory boundaries via path-based checks.
- Hook the scripts into shell aliases to swap models quickly.
