# Adapted from docker-uv-renv by Daniel Chen (MIT License)
# https://github.com/chendaniely/docker-uv-renv

# Ubuntu base image (no Python; uv installs the pinned Python version)
FROM ubuntu:24.04

# Copy a pinned version of uv into the image
COPY --from=ghcr.io/astral-sh/uv:0.13.7 /uv /uvx /usr/local/bin/

WORKDIR /workspace

# Install packages into /opt/venv instead of a .venv inside /workspace
ENV UV_PROJECT_ENVIRONMENT=/opt/venv

COPY pyproject.toml uv.lock .python-version ./

# Fails if uv.lock does not match pyproject.toml
RUN uv sync --locked
