#!/usr/bin/env bash
# Tells whether a release is the newest one of its kind, so that publishing or
# re-running an older release doesn't move "latest" or "beta" back.
# Reads GitHub's release list, as printed by "gh api --paginate --slurp", from
# standard input. Prints "true" or "false".
# Usage: is-newest-release.sh <tag> <prerelease: true|false>
set -euo pipefail

readonly tag="${1}"
readonly prerelease="${2}"

# jq sorts numbers before strings and shorter arrays before longer ones that
# start the same, which is the precedence order of semantic versions.
jq --raw-output --arg tag "${tag}" --argjson prerelease "${prerelease}" '
    def precedence:
        capture("^v(?<core>[0-9]+\\.[0-9]+\\.[0-9]+)(-(?<pre>[0-9A-Za-z.-]+))?$")
        | [.core, .pre // ""]
        | map(split(".") | map(if test("^[0-9]+$") then tonumber else . end));

    ($tag | precedence) as $current
    | [
        .[][]
        | select((.draft | not) and .prerelease == $prerelease)
        | .tag_name
        | precedence
        | select(. > $current)
    ]
    | length == 0
'
