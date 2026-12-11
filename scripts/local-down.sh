#!/usr/bin/env bash
# Stops the local stack (data is kept) and, if running, the local runners.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
(cd "$ROOT/trazzo-api" && supabase stop)
if docker ps --format '{{.Names}}' | grep -q runner; then bash "$ROOT/scripts/runner-down.sh"; fi
