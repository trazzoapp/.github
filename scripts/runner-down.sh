#!/usr/bin/env bash
# Sends workflows back to GitHub-hosted runners first, then stops the local ones.
set -euo pipefail
ORG=trazzoapp
# Repo-level variable: on the Free plan, org variables never reach private repos.
REPOS=(trazzo-admin trazzo-api trazzo-app trazzo-clients trazzo-cms trazzo-landing trazzo-packages trazzo-webapp trazzo-marketplace)
for repo in "${REPOS[@]}"; do gh variable set CI_RUNNER -R "$ORG/$repo" --body remote; done
cd "$(dirname "$0")/../infra/runner"
GITHUB_ACCESS_TOKEN=unused docker compose down
echo "Runners down; CI_RUNNER=remote (jobs run on ubuntu-latest)."
