#!/usr/bin/env bash
# Runs a command until it succeeds, at most six times over about a minute. The
# registry can briefly answer "not found" for an image that was just pushed.
# Usage: retry.sh <command> [arguments...]
set -euo pipefail

readonly attempts=6

for ((attempt = 1; attempt <= attempts; attempt++)); do
    if "$@"; then
        exit 0
    fi
    if ((attempt < attempts)); then
        delay=$((attempt * ${RETRY_DELAY:-4}))
        echo "Attempt ${attempt} of ${attempts} failed, trying again in ${delay}s" >&2
        sleep "${delay}"
    fi
done
echo "::error::Still failing after ${attempts} attempts: $*"
exit 1
