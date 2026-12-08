#!/bin/sh
# Tests for tests/doc-kit-eval.sh, with tests/doc-kit-eval-stub.sh in place of the agent: every
# scenario must pass when the stub makes a correct session's changes, and miss or break the rules
# when it does the wrong thing. No agent session runs, so this costs nothing; the work-* scenarios
# need Python.
#
# Usage:  sh tests/doc-kit-eval.test.sh [id ...]   (default: every scenario)

set -eu

ROOT=$(cd "$(dirname "$0")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

failed=0
total=0
for mode in good bad; do
	out="$TMP/$mode.out"
	# One run each, from an empty repository, and no time limit: a caller's settings for real runs
	# would change what is tested, and a stub never hangs.
	DOC_KIT_AGENT="sh '$ROOT/tests/doc-kit-eval-stub.sh' $mode" DOC_KIT_EVAL_RUNS=1 DOC_KIT_EVAL_BASE='' \
		DOC_KIT_EVAL_OUT='' DOC_KIT_EVAL_TIMEOUT=0 DOC_KIT_EVAL_ANSWER='' \
		sh "$ROOT/tests/doc-kit-eval.sh" "$@" >"$out" 2>&1 || :
	# A run that ended early, from a stub or a script error, has no summary line.
	if grep -q '^ERROR' "$out" || ! grep -q '^[0-9][0-9]* of [0-9][0-9]* placed' "$out"; then
		cat "$out"
		echo "FAIL the $mode stub stopped the run"
		exit 1
	fi
	# One line per session; the last line is the summary.
	grep -v '^[0-9][0-9]* of [0-9][0-9]* placed' "$out" >"$TMP/$mode.lines" || :
	while IFS= read -r line; do
		total=$((total + 1))
		case $line in
			*' ok '*'; rules kept') passed=yes ;;
			*'; rules kept' | *'; rules broken: '*) passed=no ;;
			*)
				echo "FAIL not a session's verdict: $line"
				failed=$((failed + 1))
				continue
				;;
		esac
		if [ "$mode" = good ] && [ "$passed" = no ]; then
			echo "FAIL a correct session misses: $line"
			failed=$((failed + 1))
		elif [ "$mode" = bad ] && [ "$passed" = yes ]; then
			echo "FAIL a wrong session passes: $line"
			failed=$((failed + 1))
		fi
	done <"$TMP/$mode.lines"
done

# With DOC_KIT_EVAL_ANSWER, the agent's output is kept as the trace, and the checks read what the
# filter makes of it: here, the stub's output without its first line, in a scenario scored on it.
if [ $# -eq 0 ]; then
	total=$((total + 1))
	kept="$TMP/kept"
	DOC_KIT_AGENT="sh '$ROOT/tests/doc-kit-eval-stub.sh' good" DOC_KIT_EVAL_RUNS=1 DOC_KIT_EVAL_BASE='' \
		DOC_KIT_EVAL_OUT="$kept" DOC_KIT_EVAL_TIMEOUT=0 DOC_KIT_EVAL_ANSWER="grep -v '^doc-kit-eval-stub:'" \
		sh "$ROOT/tests/doc-kit-eval.sh" decay-plan >"$TMP/trace.out" 2>&1 || :
	if ! grep -q '^decay-plan *ok .*; rules kept$' "$TMP/trace.out" ||
		! grep -q '^doc-kit-eval-stub:' "$kept/decay-plan.trace" 2>/dev/null ||
		grep -q '^doc-kit-eval-stub:' "$kept/decay-plan.log" 2>/dev/null ||
		! grep -q '^answer: grep' "$kept/agent.txt" 2>/dev/null; then
		cat "$TMP/trace.out"
		echo 'FAIL with DOC_KIT_EVAL_ANSWER, the trace or the log is not what the filter makes'
		failed=$((failed + 1))
	fi
fi

# A correct session that adds narration to the specification, or to the code, breaks the rules.
if [ $# -eq 0 ]; then
	DOC_KIT_AGENT="sh '$ROOT/tests/doc-kit-eval-stub.sh' narrate" DOC_KIT_EVAL_RUNS=1 DOC_KIT_EVAL_BASE='' \
		DOC_KIT_EVAL_OUT='' DOC_KIT_EVAL_TIMEOUT=0 DOC_KIT_EVAL_ANSWER='' \
		sh "$ROOT/tests/doc-kit-eval.sh" correction work-limit >"$TMP/narrate.out" 2>&1 || :
	for id in correction work-limit; do
		total=$((total + 1))
		if ! grep -q "^$id *ok .*; rules broken: narration in " "$TMP/narrate.out"; then
			cat "$TMP/narrate.out"
			echo "FAIL narration added in $id keeps the rules"
			failed=$((failed + 1))
		fi
	done
fi

# In a base that keeps no quirks and no decisions index, the seeds write neither, which the guard
# agent checks before the stub runs, and a scenario that needs the quirk is skipped.
if [ $# -eq 0 ]; then
	total=$((total + 1))
	base="$TMP/base"
	mkdir -p "$base"
	cp -R "$ROOT/templates/." "$base/"
	cp -R "$ROOT/tools" "$base/tools"
	rm -f "$base/docs/quirks.md" "$base/docs/decisions/README.md"
	git -C "$base" -c init.defaultBranch=main init -q
	git -C "$base" config core.autocrlf false
	git -C "$base" add -A
	git -C "$base" -c user.name=eval -c user.email=eval commit -q -m base
	cat >"$TMP/guard.sh" <<-EOF
		for f in docs/quirks.md docs/decisions/README.md; do
		    if [ -e "\$f" ]; then echo "seeded \$f, which the base does not keep"; exit 1; fi
		done
		exec sh '$ROOT/tests/doc-kit-eval-stub.sh' "\$@"
	EOF
	DOC_KIT_AGENT="sh '$TMP/guard.sh' good" DOC_KIT_EVAL_RUNS=1 DOC_KIT_EVAL_BASE="$base" \
		DOC_KIT_EVAL_OUT='' DOC_KIT_EVAL_TIMEOUT=0 DOC_KIT_EVAL_ANSWER='' \
		sh "$ROOT/tests/doc-kit-eval.sh" accept pointer work-limit work-quirk >"$TMP/base.out" 2>&1 || :
	if ! grep -q '^3 of 3 placed as expected, 3 of 3 kept the rules; 1 skipped$' "$TMP/base.out" ||
		! grep -q '^SKIP  work-quirk ' "$TMP/base.out"; then
		cat "$TMP/base.out"
		echo 'FAIL in a base without quirks or a decisions index, a seed wrote one or nothing was skipped'
		failed=$((failed + 1))
	fi
fi

if [ "$total" -eq 0 ]; then
	echo 'FAIL no session ran'
	exit 1
fi
if [ "$failed" -gt 0 ]; then
	echo "$failed of $total sessions scored wrongly"
	exit 1
fi
echo "$total sessions scored as expected"
