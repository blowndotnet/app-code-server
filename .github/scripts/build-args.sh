#!/usr/bin/env bash
# Writes the image's build arguments to the "args" step output.
# Usage: build-args.sh <architecture> <version>
set -euo pipefail

readonly arch="${1}"
readonly version="${2}"
readonly config="code-server/config.yaml"

{
    echo "args<<BUILD_ARGS"
    echo "BUILD_ARCH=${arch}"
    echo "BUILD_DATE=$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
    echo "BUILD_DESCRIPTION=$(yq '.description' "${config}")"
    echo "BUILD_NAME=$(yq '.name' "${config}")"
    echo "BUILD_REF=${GITHUB_SHA}"
    echo "BUILD_REPOSITORY=${GITHUB_REPOSITORY}"
    echo "BUILD_VERSION=${version}"
    echo "BUILD_ARGS"
} >> "${GITHUB_OUTPUT}"
