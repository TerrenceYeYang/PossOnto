#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

port="${1:-8799}"
echo "Serving PossOnto site at http://127.0.0.1:${port}"
exec .venv/bin/python -m http.server "$port" --directory docs
