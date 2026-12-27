#!/usr/bin/env bash
# Writes the image's build arguments to the "args" step output.
# Usage: build-args.sh <architecture> <version>
set -euo pipefail

readonly arch="${1}"
readonly version="${2}"
readonly config="code-server/config.yaml"

# Assigned separately, as a failure inside echo would go unnoticed
build_from="$(yq --exit-status ".build_from.${arch}" code-server/build.yaml)"
description="$(yq --exit-status '.description' "${config}")"
name="$(yq --exit-status '.name' "${config}")"

{
    echo "args<<BUILD_ARGS"
    echo "BUILD_ARCH=${arch}"
    echo "BUILD_DATE=$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
    echo "BUILD_DESCRIPTION=${description}"
    echo "BUILD_FROM=${build_from}"
    echo "BUILD_NAME=${name}"
    echo "BUILD_REF=${GITHUB_SHA}"
    echo "BUILD_REPOSITORY=${GITHUB_REPOSITORY}"
    echo "BUILD_VERSION=${version}"
    echo "BUILD_ARGS"
} >> "${GITHUB_OUTPUT}"
