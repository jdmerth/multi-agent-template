# Architect Hand-offs

## Backend Agent
- **Task**: Align data model with authentication plan.
  - Inputs: `shared/api/openapi.yaml` template, notes from `logbook.md` entry 2024-xx-xx.
  - Outputs: Endpoint table + schema in shared/contracts.
  - Due: T+2 days from assignment.
  - Check-ins: update `backend-agent/status.md` daily.

## Frontend Agent
- **Task**: Build onboarding flow skeleton.
  - Inputs: API endpoint stubs + UI mocks in `shared/contracts/ui/` (to be added).
  - Outputs: React route placeholders + contract validation tests.
  - Due: After BE publishes API contract v0; coordinate via logbook.
  - Check-ins: `frontend-agent/status.md` daily.

## Ops / Integration
- **Task**: Run smoke test after both agents mark tasks complete.
  - Inputs: `ops/integration/test-plan.md`.
  - Outputs: Log entry documenting results + backlog updates.
