# Shared Artifacts

Contains the single source of truth for cross-agent contracts.

Rules:
- Architect owns edits; backend and frontend propose changes via requests.
- Every artifact must reference the backlog ID that introduced or modified it.
- Keep version info alongside each contract to make coordination explicit.

Structure:
- `api/` – OpenAPI specs, security policies, schema migrations.
- `contracts/` – UI mocks, data models, integration diagrams, shared tokens.
