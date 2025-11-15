# Frontend Agent

Owns UI/UX implementation, consumes shared contracts, and coordinates with architect for scope changes.

Working guidelines:
- Treat API contracts in `shared/api` as the interface; do not modify without architect approval.
- Record experiment status, blockers, and pending reviews in `status.md`.
- When backend changes are needed, document them via `requests.md` for the architect to triage.
- Keep prototypes, component libraries, and tests rooted in this directory.
