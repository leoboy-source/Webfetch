#!/usr/bin/env bash
set -euo pipefail

SETTINGS_DIR="$HOME/.claude"
SETTINGS_FILE="$SETTINGS_DIR/settings.json"

mkdir -p "$SETTINGS_DIR"

if [[ -f "$SETTINGS_FILE" ]]; then
  BACKUP="$SETTINGS_FILE.backup.$(date +%Y%m%d-%H%M%S)"
  cp "$SETTINGS_FILE" "$BACKUP"
  echo "Backup created: $BACKUP"
fi

python3 - "$SETTINGS_FILE" <<'PY'
import json
import os
import sys

path = sys.argv[1]
data = {}

if os.path.exists(path):
    with open(path, "r", encoding="utf-8") as f:
        data = json.load(f)

if not isinstance(data, dict):
    raise SystemExit("settings.json must contain a JSON object; no changes made.")

permissions = data.setdefault("permissions", {})
if not isinstance(permissions, dict):
    raise SystemExit('"permissions" must be a JSON object; no changes made.')

allow = permissions.setdefault("allow", [])
if not isinstance(allow, list):
    raise SystemExit('"permissions.allow" must be a JSON array; no changes made.')

for tool in ("WebSearch", "WebFetch"):
    if tool not in allow:
        allow.append(tool)

with open(path, "w", encoding="utf-8") as f:
    json.dump(data, f, indent=2)
    f.write("\n")

print("Enabled WebSearch and WebFetch in", path)
PY

echo
echo "Done. Restart Claude Code, then run /permissions to check the allowed tools."
