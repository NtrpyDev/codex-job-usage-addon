#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SRC="$ROOT_DIR/skills/job-usage"
SKILL_DST="$HOME/.codex/skills/job-usage"
BIN_DST="$HOME/.local/bin/codex-job-usage"
AGENTS_FILE="$HOME/AGENTS.md"

if ! command -v ccusage >/dev/null 2>&1; then
  cat >&2 <<'EOF'
ccusage is required but was not found on PATH.

Install it first, for example:
  npm install -g ccusage

Then re-run ./install.sh.
EOF
  exit 1
fi

mkdir -p "$HOME/.codex/skills" "$HOME/.local/bin"
rm -rf "$SKILL_DST"
cp -R "$SKILL_SRC" "$SKILL_DST"
install -m 0755 "$SKILL_SRC/scripts/codex-job-usage" "$BIN_DST"

if [[ ! -f "$AGENTS_FILE" ]]; then
  cp "$ROOT_DIR/AGENTS-snippet.md" "$AGENTS_FILE"
elif ! grep -q "For each distinct user task/job, track Codex token usage" "$AGENTS_FILE"; then
  {
    printf '\n'
    cat "$ROOT_DIR/AGENTS-snippet.md"
  } >> "$AGENTS_FILE"
fi

"$BIN_DST" --help >/dev/null

cat <<EOF
Installed Codex Job Usage add-on.

Skill: $SKILL_DST
Command: $BIN_DST
Instructions: $AGENTS_FILE

Start a new Codex session or reload context so AGENTS.md is picked up.
EOF
