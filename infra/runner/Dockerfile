# Self-hosted GitHub Actions runner for the trazzoapp org, on the official image.
# Docker CLI is included: jobs with `services:` and `docker build` use the host
# Docker through the mounted socket.
FROM ghcr.io/actions/actions-runner:latest
USER root
RUN apt-get update \
  && apt-get install -y --no-install-recommends curl git jq unzip ca-certificates docker.io \
  && rm -rf /var/lib/apt/lists/*
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
# Runs as root so the job can use the mounted Docker socket.
ENV RUNNER_ALLOW_RUNASROOT=1
ENTRYPOINT ["/entrypoint.sh"]
