#!/bin/sh
# Tests the published hooks in .pre-commit-hooks.yaml as an adopter runs them: a repository whose
# config fetches them from this one, at HEAD, with RUNNER (prek or pre-commit). They must pass in a
# conformant repository, a clone of this one, and fail once a file the map names is deleted. Tests
# what is committed, not the working tree.
#
# Usage:  sh tests/doc-kit-hooks.test.sh RUNNER

set -eu

runner=${1:?usage: sh tests/doc-kit-hooks.test.sh prek|pre-commit}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
# Each runner's cache of fetched hooks, so that runs do not share one or fill the user's.
export PRE_COMMIT_HOME="$TMP/cache" PREK_HOME="$TMP/cache"

# The hooks' source: HEAD on a branch, since a runner fetches its rev from the branches and tags,
# and a CI checkout is often a detached commit on neither.
kit="$TMP/kit"
git clone -q "$ROOT" "$kit"
git -C "$kit" checkout -q "$(git -C "$ROOT" rev-parse HEAD)"
git -C "$kit" switch -q -c hooks-test
rev=$(git -C "$kit" rev-parse HEAD)

adopter="$TMP/adopter"
git clone -q "$kit" "$adopter"
git -C "$adopter" config core.autocrlf false
cat >"$adopter/.pre-commit-config.yaml" <<EOF
repos:
  - repo: $kit
    rev: $rev
    hooks:
      - id: doc-kit-check
      - id: lowercase-adr-status
      - id: no-nygard-status-section
      - id: no-template-banner
EOF

failed=0
if ! (cd "$adopter" && "$runner" run --all-files) >"$TMP/pass.out" 2>&1; then
	cat "$TMP/pass.out"
	echo "FAIL the published hooks fail under $runner in a conformant repository"
	failed=1
fi
rm "$adopter/docs/testing.md"
if (cd "$adopter" && "$runner" run --all-files) >"$TMP/fail.out" 2>&1 ||
	! grep -q 'the map names docs/testing.md but nothing matches it' "$TMP/fail.out"; then
	cat "$TMP/fail.out"
	echo "FAIL doc-kit-check does not report a deleted mapped file under $runner"
	failed=1
fi
[ "$failed" -eq 0 ] && echo "published hooks pass and fail as expected under $runner"
