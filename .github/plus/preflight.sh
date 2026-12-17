#!/usr/bin/env bash
# Local, fast checks; no APK compilation, secrets, uploads or release approval.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
git diff --check
git diff --cached --check
python3 -I -m unittest discover -s .github/plus/tests -p test_carryover_scope.py -v
python3 -I -m unittest discover -s .github/plus/tests -p test_check_requirements.py -v
python3 -I -m unittest discover -s .github/plus/tests -p test_workflow_policy.py -v
while IFS= read -r -d '' script; do bash -n "$script"; done < <(find .github/plus -maxdepth 1 -type f -name '*.sh' -print0)
echo "Preflight passed. Full ready-for-review and release validation remain mandatory."
