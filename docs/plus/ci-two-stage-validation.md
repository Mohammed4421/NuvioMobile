# Two-stage validation (maintenance candidate; not Build 22)

## Development
- Work on a branch. Run `bash .github/plus/preflight.sh` before pushing (Python 3 with PyYAML, Git and Bash required).
- Keep PRs in draft while iterating. Existing policy/review checks still run; the full checks status remains pending. Expensive comparison, transfer and unified quality jobs defer until ready for review.
- Batch related fixes and check release scope, carryover, review records and feature registry before freezing.

## Release candidate
- Mark ready only after preflight and the draft policy checks pass. All existing required checks remain required, including exact-candidate evidence.
- In the full build, policy and review records must succeed before Gradle compilation starts; the remaining build jobs run in parallel.
- Merge only a fully green candidate. The protected release workflow still requires signing, verification, migration tests and owner approvals.

## Boundaries
- No changes to test thresholds, signing, release approval, required status contexts or app source.
- No reuse of green results from another candidate SHA. Existing path-based comparisons remain intact.
- If a real test fails, fix the cause in draft. If a runner fails transiently, rerun only the failed job when possible. Do not make speculative app changes to fix infrastructure.
- Future work: measure duplicate debug builds and baseline caching separately before adopting artifact reuse. Pin sources and toolchain and verify digests; do not relax evidence checks.
