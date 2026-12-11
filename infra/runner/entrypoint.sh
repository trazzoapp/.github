#!/usr/bin/env bash
# Registers this container as an org runner and runs jobs until stopped.
# RUNNER_TOKEN is a short-lived registration token (scripts/runner-up.sh gets it with gh).
set -euo pipefail
: "${RUNNER_TOKEN:?RUNNER_TOKEN is required}"
: "${RUNNER_NAME:?RUNNER_NAME is required}"
cd /home/runner
./config.sh --unattended --replace \
  --url "https://github.com/${GITHUB_ORG:-trazzoapp}" \
  --token "$RUNNER_TOKEN" \
  --name "$RUNNER_NAME" \
  --labels "${RUNNER_LABELS:-trazzo-local}" \
  --work _work
exec ./run.sh
