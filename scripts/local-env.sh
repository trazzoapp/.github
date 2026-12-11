#!/usr/bin/env bash
# Points every app's env file at the local stack: each non-empty KEY=value of the
# app's example overrides that key; keys the example lacks or leaves empty (Mapbox,
# Stripe, CMS tokens…) keep their current value. The original file is backed up once
# under .local-env-backup/ (git-ignored, outside the repos);
# `pnpm local:env --restore` puts it back.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BACKUP="$ROOT/.local-env-backup"
TARGETS=(
  "trazzo-api/.env.example:trazzo-api/.env"
  "trazzo-webapp/.env.local.example:trazzo-webapp/.env.local"
  "trazzo-admin/.env.example:trazzo-admin/.env.local"
  "trazzo-clients/.env.local.example:trazzo-clients/.env.local"
  "trazzo-landing/.env.example:trazzo-landing/.env.local"
)
for pair in "${TARGETS[@]}"; do
  example="$ROOT/${pair%%:*}"; target="$ROOT/${pair##*:}"; saved="$BACKUP/${pair##*:}"
  if [ "${1:-}" = "--restore" ]; then
    if [ -f "$saved" ]; then mv "$saved" "$target"; echo "restored ${pair##*:}"; fi
    continue
  fi
  [ -f "$example" ] || { echo "skip ${pair%%:*} (missing)"; continue; }
  if [ ! -f "$target" ]; then cp "$example" "$target"; echo "created ${pair##*:}"; continue; fi
  if [ ! -f "$saved" ]; then mkdir -p "$(dirname "$saved")"; cp "$target" "$saved"; fi
  python3 -I - "$example" "$target" <<'PY'
import re, sys
example, target = sys.argv[1], sys.argv[2]
pattern = re.compile(r"^([A-Z0-9_]+)=(.+)$")
local = {m[1]: m[2] for line in open(example) if (m := pattern.match(line.strip()))}
lines = open(target).read().splitlines()
seen = set()
for i, line in enumerate(lines):
    key = line.split("=", 1)[0].strip()
    if key in local:
        lines[i] = f"{key}={local[key]}"
        seen.add(key)
lines += [f"{k}={v}" for k, v in local.items() if k not in seen]
open(target, "w").write("\n".join(lines) + "\n")
PY
  echo "local  ${pair##*:}"
done
