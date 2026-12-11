#!/usr/bin/env bash
# Runs a repo's workflow on this machine with act, without pushing to GitHub.
#   pnpm ci:local trazzo-api            # every job of ci.yml
#   pnpm ci:local trazzo-api typecheck  # one job
set -euo pipefail
REPO="${1:?usage: ci-local.sh <repo> [job] [workflow file]}"
JOB="${2:-}"
WORKFLOW="${3:-ci.yml}"
cd "$(dirname "$0")/../$REPO"
ARGS=(pull_request -W ".github/workflows/$WORKFLOW"
  -P ubuntu-latest=catthehacker/ubuntu:act-22.04 --container-architecture linux/arm64
  -s NPM_TOKEN="$(gh auth token)" -s GITHUB_TOKEN="$(gh auth token)")
[ -n "$JOB" ] && ARGS+=(-j "$JOB")
exec act "${ARGS[@]}"
