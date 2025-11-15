#!/usr/bin/env bash
set -euo pipefail

ROLE="architect"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ROLE_DIR="$ROOT_DIR/architect"

if [[ -z "${AGENT_CMD:-}" ]]; then
  cat <<'MSG' >&2
Set AGENT_CMD to the CLI assistant you want to launch (e.g., codex, claude).
Example: AGENT_CMD=codex ./scripts/architect-agent.sh --plan
MSG
  exit 1
fi

export ROLE_NAME="$ROLE"
export ROLE_CONTEXT_DIR="$ROLE_DIR"
export ROLE_HANDBOOK="$ROLE_DIR/README.md"
export ROLE_HANDOFF_FILE="$ROLE_DIR/handoff.md"

cd "$ROLE_DIR"
read -r -a AGENT_CMD_PARTS <<< "$AGENT_CMD"
exec "${AGENT_CMD_PARTS[@]}" "$@"
