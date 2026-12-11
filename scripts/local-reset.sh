#!/usr/bin/env bash
# Wipes the local database and reapplies trazzo-api/supabase/migrations + seed.sql.
set -euo pipefail
cd "$(dirname "$0")/../trazzo-api" && supabase db reset
