#!/usr/bin/env bash
# Starts the local runners and points every workflow at them (repo variable CI_RUNNER=local in each repo).
set -euo pipefail
cd "$(dirname "$0")/../infra/runner"
ORG=trazzoapp
RUNNER_TOKEN="$(gh api -X POST "orgs/$ORG/actions/runners/registration-token" -q .token)"
export RUNNER_TOKEN
docker compose up -d --build
# Repo-level variable: on the Free plan, org variables never reach private repos.
REPOS=(trazzo-admin trazzo-api trazzo-app trazzo-clients trazzo-cms trazzo-landing trazzo-packages trazzo-webapp trazzo-marketplace)
for repo in "${REPOS[@]}"; do gh variable set CI_RUNNER -R "$ORG/$repo" --body local; done
echo "Runners up; CI_RUNNER=local (jobs run on this machine)."
