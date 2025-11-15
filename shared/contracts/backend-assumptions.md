# Backend Assumptions

- Authentication uses bearer JWT tokens issued by identity provider TBD.
- Pagination defaults to `limit=25`, `offset` based approach.
- Error payloads follow `{ code, message, details }` contract.
