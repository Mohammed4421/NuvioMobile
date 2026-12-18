#!/usr/bin/env bash
# Fast pre-push checks for coupled release metadata and generated PortKit reports.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

base="$(python3 -I -c 'import json; print(json.load(open("portkit/compatibility.json"))["upstream_base"]["commit"])')"
[[ "${base}" =~ ^[0-9a-f]{40}$ ]] || { echo "PortKit upstream commit is invalid." >&2; exit 1; }
if ! git cat-file -e "${base}^{commit}" 2>/dev/null; then
  git fetch --no-tags --depth=1 https://github.com/NuvioMedia/NuvioMobile.git "${base}"
fi

python3 -I -m unittest discover -s .github/plus/tests \
  -k test_carryover_scope -k test_release_scope_check -k test_portkit -k test_check_requirements
