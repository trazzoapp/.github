#!/usr/bin/env bash
# Local stack: Supabase (Postgres, Auth, Storage, Studio, Mailpit) from trazzo-api/supabase.
#   pnpm local:up            # stack only
#   pnpm local:up --runner   # stack + local GitHub Actions runners
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
(cd "$ROOT/trazzo-api" && supabase start)
[ "${1:-}" = "--runner" ] && bash "$ROOT/scripts/runner-up.sh"
cat <<MSG

Local stack ready:
  API Supabase   http://127.0.0.1:55321
  Postgres       postgresql://postgres:postgres@127.0.0.1:55322/postgres
  Studio         http://127.0.0.1:55323
  Mailpit (mail) http://127.0.0.1:55324   (SMTP 127.0.0.1:55325)
Copy each app's .env.local.example to its env file, then pnpm dev:api / dev:webapp…
MSG
