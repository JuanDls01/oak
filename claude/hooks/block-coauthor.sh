#!/bin/bash
# Block any Bash command that contains Co-Authored-By.
# Receives the tool call as JSON on stdin.

if jq -r '.tool_input.command // empty' | grep -qi 'co-authored-by'; then
  echo "BLOCKED: Co-Authored-By is not allowed in commits." >&2
  exit 2
fi

exit 0
