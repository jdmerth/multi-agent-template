#!/usr/bin/env bash
set -euo pipefail

ROLE="frontend"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ROLE_DIR="$ROOT_DIR/frontend-agent"

if [[ -z "${AGENT_CMD:-}" ]]; then
  cat <<'MSG' >&2
Set AGENT_CMD to the CLI assistant you want to run (e.g., codex, claude).
Example: AGENT_CMD="codex --model gpt-5" ./scripts/frontend-agent.sh --tasks
MSG
  exit 1
fi

export ROLE_NAME="$ROLE"
export ROLE_CONTEXT_DIR="$ROLE_DIR"
export ROLE_STATUS_FILE="$ROLE_DIR/status.md"
export ROLE_REQUESTS_FILE="$ROLE_DIR/requests.md"

cd "$ROLE_DIR"
read -r -a AGENT_CMD_PARTS <<< "$AGENT_CMD"
exec "${AGENT_CMD_PARTS[@]}" "$@"
