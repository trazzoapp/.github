#!/usr/bin/env bash
# Sends workflows back to GitHub-hosted runners first, then stops the local ones.
set -euo pipefail
ORG=trazzoapp
gh variable set CI_RUNNER --org "$ORG" --visibility private --body remote
cd "$(dirname "$0")/../infra/runner"
RUNNER_TOKEN=unused docker compose down
echo "Runners down; CI_RUNNER=remote (jobs run on ubuntu-latest)."
