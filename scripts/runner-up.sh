#!/usr/bin/env bash
# Starts the local runners and points every workflow at them (org variable CI_RUNNER=local).
set -euo pipefail
cd "$(dirname "$0")/../infra/runner"
ORG=trazzoapp
RUNNER_TOKEN="$(gh api -X POST "orgs/$ORG/actions/runners/registration-token" -q .token)"
export RUNNER_TOKEN
docker compose up -d --build
gh variable set CI_RUNNER --org "$ORG" --visibility private --body local
echo "Runners up; CI_RUNNER=local (jobs run on this machine)."
