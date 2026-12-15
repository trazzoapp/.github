# Self-hosted GitHub Actions runner for the trazzoapp org, on the official image.
# Docker CLI is included: jobs with `services:` and `docker build` use the host
# Docker through the mounted socket.
FROM ghcr.io/actions/actions-runner:latest
USER root
RUN apt-get update \
  && apt-get install -y --no-install-recommends curl git jq unzip ca-certificates docker.io \
  && rm -rf /var/lib/apt/lists/*
# Workflows call `corepack enable` before actions/setup-node, as on ubuntu-latest,
# so the runner needs a system Node (with corepack) on PATH.
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
  && apt-get install -y --no-install-recommends nodejs \
  && rm -rf /var/lib/apt/lists/*
# GitHub CLI, as on ubuntu-latest: version.yml merges the Version Packages PR
# and release.yml dispatches publish.yml with `gh`.
RUN curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg \
    -o /usr/share/keyrings/githubcli-archive-keyring.gpg \
  && echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" \
    > /etc/apt/sources.list.d/github-cli.list \
  && apt-get update \
  && apt-get install -y --no-install-recommends gh \
  && rm -rf /var/lib/apt/lists/*
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
# Runs as root so the job can use the mounted Docker socket.
ENV RUNNER_ALLOW_RUNASROOT=1
ENTRYPOINT ["/entrypoint.sh"]
