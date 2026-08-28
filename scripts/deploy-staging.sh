#!/usr/bin/env sh
set -eu
test "${ENVIRONMENT:-}" = "staging" || { echo "ENVIRONMENT must be staging" >&2; exit 2; }
docker compose up -d --build app db

