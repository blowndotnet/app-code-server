#!/usr/bin/env bash
# Checks that a built image has its tools and extensions, and that code-server
# starts and serves its health check. It doesn't run the app's own startup
# scripts, because those need the Home Assistant Supervisor.
# Usage: test-image.sh <image>
set -euo pipefail

readonly image="${1}"
container=""

# shellcheck disable=SC2329 # The trap below calls it
cleanup() {
    if [[ -n "${container}" ]]; then
        docker rm --force "${container}" > /dev/null
    fi
}
trap cleanup EXIT

echo "::group::Tools"
docker run --rm --entrypoint /bin/bash "${image}" -ec '
    code-server --version
    esphome version
    yamllint --version
    git --version
    test -x /usr/bin/ha
'
echo "::endgroup::"

echo "::group::Extensions"
docker run --rm --interactive --entrypoint python3 "${image}" - <<'PYTHON'
import json
import pathlib
import sys

root = pathlib.Path("/usr/local/lib/code-server/lib/vscode/extensions")
failed = False
for line in pathlib.Path("/root/vscode.extensions").read_text().split():
    name, version = line.split("#")
    try:
        manifest = root / f"{name}-{version}" / "package.json"
        package = json.loads(manifest.read_text(encoding="utf-8-sig"))
        found = f"{package['publisher']}.{package['name']}#{package['version']}"
    except (OSError, ValueError, KeyError) as err:
        found = repr(err)
    if found.lower() == line.lower():
        print(f"{line}: ok")
    else:
        print(f"::error::Expected extension {line}, found {found}")
        failed = True
sys.exit(failed)
PYTHON
echo "::endgroup::"

echo "::group::Startup"
container=$(docker run --detach --entrypoint code-server "${image}" \
    --auth none --host 127.0.0.1 --port 1337 \
    --disable-telemetry --disable-update-check)
for _ in {1..30}; do
    if docker exec "${container}" \
        curl --fail --silent --max-time 5 http://127.0.0.1:1337/healthz; then
        echo
        echo "code-server is up"
        echo "::endgroup::"
        exit 0
    fi
    sleep 1
done
docker logs "${container}"
echo "::endgroup::"
echo "::error::code-server did not answer its health check within 30 seconds"
exit 1
