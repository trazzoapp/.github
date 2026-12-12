#!/usr/bin/env bash
# Registers this container as an org runner and runs jobs until it stops.
# Each start asks GitHub for a fresh registration token with GITHUB_ACCESS_TOKEN
# (the gh token, needs admin:org), so Docker can restart a runner that dropped
# its session, or after a reboot, without `pnpm runner:up`.
set -euo pipefail
: "${GITHUB_ACCESS_TOKEN:?GITHUB_ACCESS_TOKEN is required (run pnpm runner:up)}"
: "${RUNNER_NAME:?RUNNER_NAME is required}"
ORG="${GITHUB_ORG:-trazzoapp}"
REGISTRATION_TOKEN="$(curl -fsS -X POST \
  -H "Authorization: Bearer $GITHUB_ACCESS_TOKEN" \
  -H "Accept: application/vnd.github+json" \
  "https://api.github.com/orgs/$ORG/actions/runners/registration-token" | jq -r .token)"
cd /home/runner
rm -f .runner .credentials .credentials_rsaparams
./config.sh --unattended --replace \
  --url "https://github.com/$ORG" \
  --token "$REGISTRATION_TOKEN" \
  --name "$RUNNER_NAME" \
  --labels "${RUNNER_LABELS:-trazzo-local}" \
  --work _work
exec ./run.sh
