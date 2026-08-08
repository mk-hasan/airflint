#!/usr/bin/env bash
# Cloud Agent install script for airflint.
#
# airflint's poetry.lock pins apache-airflow 2.3.2, which supports Python <= 3.10,
# while the default Cloud Agent image ships a newer Python. This script provisions
# Python 3.10 and Poetry 1.8.5 (compatible with the project's lock-version 1.1 lock
# file), then installs project dependencies. It is idempotent: re-running it is a
# no-op once the toolchain and dependencies are already in place.
set -euo pipefail

POETRY_VERSION="1.8.5"
export DEBIAN_FRONTEND=noninteractive
export PATH="${HOME}/.local/bin:${PATH}"

# 1. Ensure Python 3.10 is available (via the deadsnakes PPA on Ubuntu).
if ! command -v python3.10 >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install -y --no-install-recommends software-properties-common
  sudo add-apt-repository -y ppa:deadsnakes/ppa
  sudo apt-get update
  sudo apt-get install -y --no-install-recommends \
    python3.10 python3.10-venv python3.10-dev python3.10-distutils
fi

# 2. Ensure Poetry 1.8.5 is installed and on a stable PATH.
if ! command -v poetry >/dev/null 2>&1; then
  curl -sSL https://install.python-poetry.org | POETRY_VERSION="${POETRY_VERSION}" python3 -
fi
# Expose poetry on the default PATH so later shells/commands find it.
sudo ln -sf "${HOME}/.local/bin/poetry" /usr/local/bin/poetry

# 3. Install project dependencies into an in-project virtualenv using Python 3.10.
poetry config virtualenvs.in-project true
poetry env use python3.10
poetry install --no-interaction
