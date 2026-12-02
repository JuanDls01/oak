#!/bin/bash
# PreToolUse hook for Bash: heavy commands (tests, typecheck, builds, installs) must go
# through `heavy-gate` (~/.local/bin/heavy-gate) so parallel agents queue instead of
# saturating the machine. Blocks the call with a hint; the agent re-runs it gated.

cmd=$(jq -r '.tool_input.command // empty')
[ -z "$cmd" ] && exit 0
case "$cmd" in *heavy-gate*) exit 0 ;; esac

# One segment per simple command, without leading env assignments or wrappers.
heavy=$(printf '%s\n' "$cmd" |
  perl -pe 's/(&&|\|\||;|\||\$\(|\(|`)/\n/g' |
  perl -pe 's/^\s+//; s/^((?:[A-Za-z_][A-Za-z0-9_]*=\S*|time|exec|command|nice(?:\s+-n\s*-?\d+)?)\s+)*//' |
  grep -E '^((bunx|npx|bun x|pnpm (exec|dlx)|yarn)[[:space:]]+)?(\./)?(node_modules/\.bin/)?(vitest|tsc|tsgo|jest|next[[:space:]]+(build|typegen))([[:space:]]|$)|^(bun|npm|pnpm|yarn)[[:space:]]+((run[[:space:]]+)?(test|build|check:types|typecheck)|install|i|ci|add)([[:space:]]|$)' |
  grep -vE -- '--(version|help|init)([[:space:]]|$)' |
  head -1)

[ -z "$heavy" ] && exit 0

cat >&2 <<EOF
Blocked by heavy-gate: \`$heavy\` is a heavy command. Several agents share this machine, so tests, typecheck, builds and installs queue for a machine-wide slot.
Run it again with \`heavy-gate\` in front of the heavy part, e.g. \`heavy-gate $heavy\` or \`cd <dir> && heavy-gate $heavy\`.
It may wait for a slot before starting, so give the Bash call a generous timeout.
EOF
exit 2
