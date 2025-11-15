# Integration Test Plan

## Scope
Ensure backend and frontend agents deliver compatible artifacts before merging to main.

## Checklist
- [ ] Verify backend branch merges cleanly and only touches allowed directories.
- [ ] Run backend unit tests (command TBD) and capture output.
- [ ] Run frontend unit tests (command TBD) and capture output.
- [ ] Execute contract validation script comparing `shared/api/openapi.yaml` with frontend API client.
- [ ] Update `architect/logbook.md` with pass/fail summary.
