FROM python:3.10-bookworm

# System packages: git/curl for source checkout and general tooling.
RUN apt-get update \
    && apt-get install -y --no-install-recommends git curl \
    && rm -rf /var/lib/apt/lists/*

# Pin Poetry to a version compatible with this project's lock file (lock-version 1.1)
# and keep the virtualenv inside the project so it is captured by snapshots/builds.
ENV POETRY_VERSION=1.8.5 \
    POETRY_VIRTUALENVS_IN_PROJECT=true \
    POETRY_NO_INTERACTION=1

RUN pip install --no-cache-dir "poetry==${POETRY_VERSION}"
