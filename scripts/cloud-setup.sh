#!/usr/bin/env bash
# Prepare a Claude Code cloud session: create .venv and install the package. Idempotent.
set -euo pipefail
cd "$(dirname "$0")/.."
uv sync --quiet
