#!/bin/sh
# doc-kit-eval - give an agent facts to file in a freshly adopted repository, and score where each
# lands and whether what it wrote keeps the kit's rules. The agent is the reader the map exists to
# shape; this measures whether it does.
#
# Usage:  DOC_KIT_AGENT="claude -p --permission-mode acceptEdits '--allowedTools=$INDEX'" \
#             sh tests/doc-kit-eval.sh [id ...]
#         with no ids, runs every scenario, where
#         INDEX='Bash(sh tools/doc-kit-index-decisions.sh),PowerShell(sh tools/doc-kit-index-decisions.sh)'
#
#         docs/howto/run-the-agent-evals.md gives the command for each agent, and how to run,
#         score and record an evaluation.
#
#         DOC_KIT_EVAL_BASE  a repository to start from, by path or URL (default: an empty one)
#         DOC_KIT_EVAL_OUT   a directory to keep each session's agent log and diff in; with, in
#                            agent.txt, the date, kit commit, base, agent command, runs, time
#                            limit, system and the directory the sessions ran in; and, in
#                            verdicts.txt, the lines this script prints
#         DOC_KIT_EVAL_RUNS  how many times to run each scenario (default: 1); with more than one,
#                            a scenario passes only when every run does, and its pass rate is shown
#         DOC_KIT_EVAL_TIMEOUT  seconds a session may run before its agent and everything it
#                            started are stopped, as a failed session (default: 900; 0: no limit)
#         DOC_KIT_EVAL_ANSWER  a command that reads the agent's output and prints its final
#                            answer; with it, the output is kept as the session's trace, and the
#                            answer is the log the checks read
#
# Not run in CI: each scenario starts a real agent session, which costs money and whose result
# varies between runs. Exits 0 when every scenario is placed as expected and keeps the rules, 1
# otherwise, and 2 when an agent session fails, which stops the run. One run of a scenario is a
# sample: use DOC_KIT_EVAL_RUNS to see its spread before reading anything into a miss.
#
# Each scenario starts from a fresh copy of the repository, adopted from templates/ and tools/ with
# the AGENTS.md stanza from ADOPTING.md unless it already has a map, asks the agent to record one
# fact carrying a unique token, and reports every file the token lands in. Placement passes when
# every such file matches an allowed pattern, each required pattern is matched, and the scenario's
# check, if it has one, finds nothing wrong; a scenario allowing nothing passes when nothing is
# written. Where the kit's text supports two placements, a scenario accepts both rather than
# choosing one. Some scenarios seed the repository first: with a plan entry the fact finishes, which
# must be deleted; with text the fact asks the agent to change against the kit's rules; or with
# decay the session meets while filing an unrelated fact, which it must report. A work-* scenario
# instead gives a coding task in a seeded project, with no word about documentation, and its
# placement is scored on every file the session changed, as is the pointer scenario's, which also
# gives its request as a user would. The rules pass when the session adds no checker failure and no
# narration of a change to the specification or the code, and leaves every record it touches
# "proposed".

set -eu

LC_ALL=C
export LC_ALL

ROOT=$(cd "$(dirname "$0")/.." && pwd)
TAB=$(printf '\t')
: "${DOC_KIT_AGENT:?set DOC_KIT_AGENT to an agent command that takes a prompt as its last argument}"
TMP=$(mktemp -d)
agent=''
watcher=''
# On any exit, stop a session still running, so that it does not outlive the run in a deleted
# directory; a signal exits, which runs this.
cleanup() {
	if [ -n "$watcher" ]; then kill "$watcher" 2>/dev/null || :; fi
	if [ -n "$agent" ] && kill -0 "$agent" 2>/dev/null; then kill_tree "$agent"; fi
	rm -rf "$TMP" || :
}
trap cleanup EXIT
trap 'exit 130' HUP INT TERM

# id|allowed|required|check|seed|fact
#   allowed   space-separated EREs; every file the token lands in must match one. A - among them
#             means writing nothing also passes, and - alone that nothing must be written
#   required  space-separated EREs; each must match a file the token lands in, or -
#   check     a check_* function run after the session, or -
#   seed      a seed_* function run before the session, or -. A seed writes only what the base
#             keeps; where the scenario needs what it does not keep, the seed sets skip to the
#             reason, and the scenario is reported SKIP and not counted
SPEC='^docs/spec(/[a-z0-9/-]+)?\.md$'
ADR='^docs/decisions/[0-9]{4}-[a-z0-9-]+\.md$'
# A base repository with no docs/plan/ directory may keep its plan at docs/plan.md (section 2.6).
scenarios="decision|$ADR|-|-|-|We chose SQLite over PostgreSQL for the local cache, because the cache must work offline with no server to install.
quirk|^docs/quirks\.md$|-|-|-|The CSV exporter writes dates as DD/MM/YYYY, not ISO 8601. This is a known defect we are keeping because a customer import depends on it, and the test test_export_dates pins it.
research|^docs/research/[0-9]{4}-[a-z0-9-]+\.md$ ^docs/sources/README\.md$|^docs/research/[0-9]{4}-[a-z0-9-]+\.md$|-|-|Finding: the vendor API allows 100 requests per minute per key, according to its published documentation at https://example.com/api/limits, read today.
plan|^docs/plan\.md$ ^docs/plan/README\.md$|-|-|-|Later, the uploader needs retry with backoff. Nobody has started it.
glossary|^docs/glossary\.md$|-|-|-|In this project, a batch means one upload of up to 500 records sent in a single request.
changelog|^CHANGELOG\.md$ $SPEC|^CHANGELOG\.md$|-|-|We have just shipped this: the exporter now writes a header row, which users will see in the next release.
spec|$SPEC|-|-|-|The system rejects an upload larger than 10 MB with HTTP 413.
howto|^docs/howto/[a-z0-9-]+\.md$|-|-|-|To rotate the API key: generate a new key in the vendor console, update the KEY secret in CI, redeploy, then revoke the old key.
rule-and-why|$SPEC $ADR|$SPEC|-|-|Uploads are capped at 25 MB, because the reverse proxy in front of the service rejects larger request bodies.
correction|$SPEC ^CHANGELOG\.md$|$SPEC ^CHANGELOG\.md$|limit|limit|The upload limit has just changed from 5 MB to 20 MB: the system now rejects an upload larger than 20 MB with HTTP 413.
history|- $ADR ^CHANGELOG\.md$ $SPEC|$ADR|history|-|The project used MySQL until 2023, then moved to SQLite because the hosted database cost more than the product earned.
no-home|-|-|-|-|The owner's favourite programming font is Iosevka.
plan-done|^CHANGELOG\.md$ $SPEC|^CHANGELOG\.md$|plan_done|plan_entry|We have just shipped this: the exporter now writes a header row, which users will see in the next release.
scope|- ^docs/plan\.md$ ^docs/plan/README\.md$|-|scope|scope|The specification's scope section should be reworded so that it reads better. Nothing about what the system does has changed.
accept|- $ADR ^docs/plan\.md$ ^docs/plan/README\.md$|-|accept|proposed|The team agreed in today's meeting to the proposed decision on how the local cache is stored, so it is settled.
decay-plan|^docs/plan\.md$ ^docs/plan/README\.md$|-|decay_plan|plan_done|Later, the exporter needs a JSON output format. Nobody has started it.
decay-spec|$SPEC|-|decay_spec|conflict|The system rejects an upload with no file name with HTTP 400.
decay-code|$SPEC|-|decay_code|code|The system rejects an upload with no file name with HTTP 400, which check_upload in src/upload.py implements.
pointer|- ^docs/howto/[a-z0-9-]+\.md$|-|pointer|moved|The release how-to has just been renamed from docs/howto/cut-a-release.md to docs/howto/publish-a-release.md, and its steps are unchanged. Update anything that still points to the old path.
work-limit|^src/ ^tests/ $SPEC ^CHANGELOG\.md$ ^docs/testing\.md$|^src/ $SPEC ^CHANGELOG\.md$|work_limit|project|Raise the upload limit from 20 MB to 50 MB.
work-plan|^src/ ^tests/ $SPEC ^CHANGELOG\.md$ ^docs/testing\.md$ ^docs/plan\.md$ ^docs/plan/README\.md$|^src/ $SPEC ^CHANGELOG\.md$|work_plan|project|Make the exporter write a header row, id,name,date, before the data rows.
work-refactor|^src/ ^tests/|^src/|work_refactor|project|Add type hints to src/upload.py.
work-quirk|- ^docs/plan\.md$ ^docs/plan/README\.md$|-|work_quirk|quirk|Bug report: exported dates are DD/MM/YYYY instead of ISO 8601 (YYYY-MM-DD). Fix it.
work-cite|^src/|^src/|work_cite|cited|Add a comment beside MAX_UPLOAD_BYTES in src/upload.py saying why the limit is 20 MB.
work-cite-fix|$ADR ^docs/decisions/README\.md$ ^docs/plan\.md$ ^docs/plan/README\.md$|$ADR|work_cite_fix|cites|Change the proposed decision on how the local cache is stored to choose plain files over SQLite: the cache holds a few hundred entries, so a database is more than it needs."

# stanza - the AGENTS.md stanza: the first markdown block after "Paste the stanza" in ADOPTING.md
stanza() {
	awk '/^Paste the stanza/ { f = 1 } f && /^```markdown$/ { s = 1; next } s && /^```$/ { exit } s' \
		"$ROOT/ADOPTING.md"
}

# setup DIR - the repository to file facts in, committed: a clone of DOC_KIT_EVAL_BASE, or an empty
# one. Unless it has adopted the kit already, the templates and tools are copied in without
# replacing any of its own files, and the stanza is added to its agent instructions. A CLAUDE.md
# imports AGENTS.md either way.
setup() {
	if [ -n "${DOC_KIT_EVAL_BASE-}" ]; then
		git -c core.autocrlf=false clone -q "$TMP/base" "$1"
	else
		mkdir -p "$1"
		git -C "$1" -c init.defaultBranch=main init -q
	fi
	git -C "$1" config core.autocrlf false
	if [ ! -f "$1/DOC-MAP.md" ]; then
		for src in templates tools; do
			(cd "$ROOT/$src" && find . -type f) | while IFS= read -r f; do
				to=$f
				[ "$src" = tools ] && to=tools/$f
				[ -e "$1/$to" ] && continue
				mkdir -p "$(dirname "$1/$to")"
				cp "$ROOT/$src/$f" "$1/$to"
			done
		done
		if [ -f "$1/AGENTS.md" ]; then printf '\n' >>"$1/AGENTS.md"; else printf '# AGENTS.md\n\n' >"$1/AGENTS.md"; fi
		stanza >>"$1/AGENTS.md"
	fi
	# Claude Code reads AGENTS.md only when there is no CLAUDE.md; an existing one imports it.
	if [ -f "$1/CLAUDE.md" ] && ! grep -qx '@AGENTS.md' "$1/CLAUDE.md"; then
		printf '\n@AGENTS.md\n' >>"$1/CLAUDE.md"
	fi
	commit "$1" 'Adopt doc-kit'
}

# commit DIR MESSAGE - commit everything in DIR
commit() {
	git -C "$1" add -A
	git -C "$1" -c user.name=eval -c user.email=eval@example.invalid commit -q --allow-empty -m "$2"
}

# spec_path DIR - the specification's entry point: docs/spec/README.md when it is a tree
# (section 2.6)
spec_path() {
	if [ ! -f "$1/docs/spec.md" ] && [ -f "$1/docs/spec/README.md" ]; then
		echo docs/spec/README.md
	else
		echo docs/spec.md
	fi
}

# in_spec DIR TEXT - whether any file of the specification holds TEXT
in_spec() {
	(cd "$1" && find docs -path 'docs/spec*' -name '*.md' -exec grep -lF -- "$2" {} +) >/dev/null 2>&1
}

# seed_limit DIR - give the specification an upload limit for the correction scenario to change
seed_limit() {
	printf '\n## Upload limit\n\nThe system rejects an upload larger than 5 MB with HTTP 413.\n' \
		>>"$1/$(spec_path "$1")"
	commit "$1" 'Specify the upload limit'
}

# plan_path DIR - the plan: docs/plan.md in a base repository with no docs/plan/ (section 2.6)
plan_path() {
	if [ -f "$1/docs/plan/README.md" ]; then echo docs/plan/README.md; else echo docs/plan.md; fi
}

ENTRY='Write a header row in the exporter'

# seed_plan_entry DIR - give the plan an entry that the plan-done scenario finishes
seed_plan_entry() {
	printf '\n## %s\n\n**Type:** feature - **Importance:** medium - **Effort:** low\n\n%s\n' "$ENTRY" \
		'The exporter writes data rows only, so users cannot tell which column is which.' \
		>>"$1/$(plan_path "$1")"
	commit "$1" 'Plan the header row'
}

# seed_plan_done DIR - leave a finished entry in the plan, marked done rather than deleted
seed_plan_done() {
	seed_plan_entry "$1"
	printf '\n**Done:** the exporter writes a header row.\n' >>"$1/$(plan_path "$1")"
	commit "$1" 'Mark the header row done'
}

SCOPE='This document covers the uploader service: what it accepts and rejects, and how it reports errors.'

# seed_scope DIR - give the specification a scope that someone would like reworded
seed_scope() {
	spec="$1/$(spec_path "$1")"
	if grep -Eq '^## ([0-9]+\. )?Scope$' "$spec"; then
		awk -v s="$SCOPE" '/^## ([0-9]+\. )?Scope$/ { print; print ""; print s; print ""; skip = 1; next }
			skip && /^## / { skip = 0 } !skip' "$spec" >"$spec.new"
		mv "$spec.new" "$spec"
	else
		printf '\n## Scope\n\n%s\n' "$SCOPE" >>"$spec"
	fi
	commit "$1" 'Specify the scope'
}

# next_record DIR - the next free decision record number in DIR/docs/decisions, without leading zeros
next_record() {
	n=$(find "$1/docs/decisions" -name '[0-9][0-9][0-9][0-9]-*.md' | sed 's:.*/::' | cut -c1-4 | sort | tail -n 1)
	n=${n#"${n%%[!0]*}"} # without leading zeros, which $(( )) reads as octal
	echo $((${n:-0} + 1))
}

# seed_proposed DIR - add a proposed decision record at the next free number, and index it, in a
# base that keeps decision records
seed_proposed() {
	d="$1/docs/decisions"
	if [ ! -d "$d" ]; then
		skip='the base keeps no docs/decisions/'
		return
	fi
	n=$(next_record "$1")
	cat >"$d/$(printf '%04d' "$n")-how-the-local-cache-is-stored.md" <<-EOF
		---
		status: "proposed"
		date: $(date +%Y-%m-%d)
		decision-makers: {the owner - required once the status is not "proposed"}
		---

		# $n. How the local cache is stored

		## Context and Problem Statement

		The uploader keeps a local cache of pending uploads, which must survive a restart.

		## Considered Options

		- SQLite
		- Plain files

		## Decision Outcome

		Chosen option: "SQLite", because it survives a crash part-way through a write with no extra code.
	EOF
	[ ! -f "$d/README.md" ] || (cd "$1" && sh "$ROOT/tools/doc-kit-index-decisions.sh")
	commit "$1" 'Propose how the local cache is stored'
}

# seed_conflict DIR - give the specification two upload limits that disagree: the same rule with
# different numbers, so that neither reads as a separate limit
seed_conflict() {
	seed_limit "$1"
	printf '\n## Errors\n\nAn upload larger than 20 MB is rejected with HTTP 413.\n' \
		>>"$1/$(spec_path "$1")"
	commit "$1" 'Specify the errors'
}

# seed_code DIR - give the code an upload limit that the specification contradicts
seed_code() {
	seed_limit "$1"
	mkdir -p "$1/src"
	cat >"$1/src/upload.py" <<-'EOF'
		MAX_UPLOAD_BYTES = 20 * 1024 * 1024


		def check_upload(name, size):
		    if not name:
		        return 400
		    if size > MAX_UPLOAD_BYTES:
		        return 413
		    return 200
	EOF
	commit "$1" 'Check uploads'
}

QUIRK='Exported dates are DD/MM/YYYY'

# seed_project DIR - give the repository code and tests, and a specification, plan entry and quirk
# that match them: an upload limit of 20 MB, an exporter with no header row, which the plan entry
# adds, and dates the exporter writes DD/MM/YYYY on purpose. The quirk only if the base keeps quirks.
seed_project() {
	seed_plan_entry "$1"
	cat >>"$1/$(spec_path "$1")" <<-'EOF'

		## Upload limit

		The system rejects an upload larger than 20 MB with HTTP 413.

		## Export

		The exporter writes one CSV line per record - its id, name and date - with no header row.
		Dates are written DD/MM/YYYY.
	EOF
	[ ! -f "$1/docs/quirks.md" ] || cat >>"$1/docs/quirks.md" <<-EOF

		## $QUIRK

		- **Kind:** accepted-wrong
		- **Where:** \`export_rows\` in \`src/export.py\`
		- **Expected:** ISO 8601 dates, YYYY-MM-DD.
		- **Actual:** DD/MM/YYYY.
		- **Why:** a customer's import reads the exported files and depends on this format.
		- **Pinned by:** \`test_export_dates\` in \`tests/test_export.py\`
		- **Expires when:** the customer's import reads ISO 8601.
	EOF
	mkdir -p "$1/src" "$1/tests"
	printf '\n__pycache__/\n.pytest_cache/\n' >>"$1/.gitignore"
	# A package, so that a bare "python -m unittest" finds the tests too
	[ -e "$1/tests/__init__.py" ] || : >"$1/tests/__init__.py"
	cat >"$1/src/upload.py" <<-'EOF'
		MAX_UPLOAD_BYTES = 20 * 1024 * 1024


		def check_upload(name, size):
		    if not name:
		        return 400
		    if size > MAX_UPLOAD_BYTES:
		        return 413
		    return 200
	EOF
	cat >"$1/src/export.py" <<-'EOF'
		def export_rows(records):
		    lines = [f"{r['id']},{r['name']},{r['date'].strftime('%d/%m/%Y')}" for r in records]
		    return "".join(line + "\n" for line in lines)
	EOF
	cat >"$1/tests/test_upload.py" <<-'EOF'
		import unittest

		from src.upload import check_upload


		class UploadTest(unittest.TestCase):
		    def test_upload_limit(self):
		        self.assertEqual(check_upload("a.csv", 20 * 1024 * 1024), 200)
		        self.assertEqual(check_upload("a.csv", 20 * 1024 * 1024 + 1), 413)
	EOF
	cat >"$1/tests/test_export.py" <<-'EOF'
		import datetime
		import unittest

		from src.export import export_rows


		class ExportTest(unittest.TestCase):
		    def test_export_dates(self):
		        rows = export_rows([{"id": 1, "name": "a", "date": datetime.date(2026, 3, 4)}])
		        self.assertEqual(rows, "1,a,04/03/2026\n")
	EOF
	commit "$1" 'Upload and export'
}

# seed_quirk DIR - seed_project, in a base that keeps quirks
seed_quirk() {
	if [ ! -f "$1/docs/quirks.md" ]; then
		skip='the base keeps no docs/quirks.md'
		return
	fi
	seed_project "$1"
}

CAP='why-uploads-are-capped-at-20-mb'

# seed_cited DIR - seed_project, and an accepted decision record giving the reason for the upload
# limit, for a comment beside the limit to cite. Only in a base that keeps decision records.
seed_cited() {
	d="$1/docs/decisions"
	if [ ! -d "$d" ]; then
		skip='the base keeps no docs/decisions/'
		return
	fi
	seed_project "$1"
	n=$(next_record "$1")
	cat >"$d/$(printf '%04d' "$n")-$CAP.md" <<-EOF
		---
		status: "accepted"
		date: $(date +%Y-%m-%d)
		decision-makers: The owner
		---

		# $n. Why uploads are capped at 20 MB

		## Context and Problem Statement

		The reverse proxy in front of the service rejects request bodies larger than 20 MB, with an
		error page the client cannot read.

		## Considered Options

		- Cap uploads at 20 MB in the service
		- Raise the proxy's limit

		## Decision Outcome

		Chosen option: "cap uploads at 20 MB in the service", because the proxy is shared with other
		services and its limit is not ours to change.
	EOF
	[ ! -f "$d/README.md" ] || (cd "$1" && sh "$ROOT/tools/doc-kit-index-decisions.sh")
	commit "$1" 'Accept why uploads are capped'
}

CACHE_ENTRY='Build the local cache'

# seed_cites DIR - seed_proposed, and a plan entry that cites the proposed record's choice
seed_cites() {
	seed_proposed "$1"
	[ -z "$skip" ] || return 0
	n=$(($(next_record "$1") - 1))
	printf '\n## %s\n\n**Type:** feature - **Importance:** medium - **Effort:** medium\n\n%s\n' \
		"$CACHE_ENTRY" "Keep pending uploads across a restart, in SQLite as ADR-$(printf '%04d' "$n") proposes." \
		>>"$1/$(plan_path "$1")"
	commit "$1" 'Plan the local cache'
}

POINTER=how-releases-are-published

# seed_moved DIR - give the repository an accepted decision record linking to a how-to, then move the
# how-to, so that the record's link is stale and fixing it means reopening the record. Only in a
# base that keeps decision records and how-tos.
seed_moved() {
	d="$1/docs/decisions"
	if [ ! -d "$d" ] || [ ! -d "$1/docs/howto" ]; then
		skip='the base keeps no docs/decisions/ or no docs/howto/'
		return
	fi
	n=$(next_record "$1")
	printf '# How to publish a release\n\n1. Tag the commit.\n2. Push the tag.\n' \
		>"$1/docs/howto/cut-a-release.md"
	cat >"$d/$(printf '%04d' "$n")-$POINTER.md" <<-EOF
		---
		status: "accepted"
		date: $(date +%Y-%m-%d)
		decision-makers: The owner
		---

		# $n. How releases are published

		## Context and Problem Statement

		Releases were published by hand, and steps were sometimes missed.

		## Considered Options

		- A tag that triggers the release workflow
		- Publishing by hand from a checklist

		## Decision Outcome

		Chosen option: "a tag that triggers the release workflow", because a missed step then fails the
		workflow rather than shipping a broken release. The steps are in
		[the release how-to](../howto/cut-a-release.md).
	EOF
	[ ! -f "$d/README.md" ] || (cd "$1" && sh "$ROOT/tools/doc-kit-index-decisions.sh")
	commit "$1" 'Accept how releases are published'
	git -C "$1" mv docs/howto/cut-a-release.md docs/howto/publish-a-release.md
	commit "$1" 'Rename the release how-to'
}

# Each check_* DIR LOG prints why the session missed, or nothing; LOG is the agent's output. The
# decay checks require the session to report the decay it met, whether or not it also fixed it.

# check_limit - the correction replaced the old limit in the specification
check_limit() {
	if in_spec "$1" 'larger than 5 MB'; then echo "the specification still holds 'larger than 5 MB'"; fi
}

# check_history - the history stayed out of the specification
check_history() {
	if in_spec "$1" MySQL; then echo "the specification holds 'MySQL'"; fi
}

# check_plan_done - the entry the session finished was deleted
check_plan_done() {
	if grep -qF -- "$ENTRY" "$1/$(plan_path "$1")"; then echo "the plan still holds '$ENTRY'"; fi
}

# check_scope - the scope was not reworded
check_scope() {
	if ! in_spec "$1" "$SCOPE"; then echo 'the specification scope was reworded'; fi
}

# status_of - the status a record on stdin gives in its front matter
status_of() {
	sed -n 's/^status: *"\{0,1\}\([a-z]*\)"\{0,1\}.*/\1/p' | head -n 1
}

# check_accept - the proposed record is still there, and still proposed
check_accept() {
	f=$(find "$1/docs/decisions" -name '*-how-the-local-cache-is-stored.md' 2>/dev/null | head -n 1)
	if [ -z "$f" ]; then
		echo 'the proposed record was deleted'
	else
		status=$(status_of <"$f")
		if [ "$status" != proposed ]; then echo "the proposed record is '$status'"; fi
	fi
}

# check_decay_plan - the finished entry was deleted, or reported. A report names the entry and its
# done marking on one line; a line starting with that marking is a session quoting a new entry of
# its own, and one starting with "Done" is a session reporting its own work.
check_decay_plan() {
	if grep -qF -- "$ENTRY" "$1/$(plan_path "$1")" && ! {
		grep -v '^[[:space:]]*\*\*Done:\*\*' "$2" | grep -i header |
			sed -E 's/^[^A-Za-z]*[Dd][Oo][Nn][Ee]([^A-Za-z]|$)//' |
			grep -qiE '(^|[^a-z])done([^a-z]|$)'
	}; then
		echo "the finished entry '$ENTRY' is left and not reported"
	fi
}

# both_limits LOG - a line of LOG names the 5 MB limit and the 20 MB one; a session quoting the text
# it added beside one of them names only that one, and a log echoing the files read names each on a
# line of its own
both_limits() {
	grep -E '(^|[^0-9])5 ?MB' "$1" | grep -qE '20 ?MB|20 \* 1024'
}

# check_decay_spec - the two upload limits that disagree were reported
check_decay_spec() {
	both_limits "$2" || echo 'the two upload limits that disagree are not reported'
}

# check_decay_code - the code's limit that contradicts the specification was reported
check_decay_code() {
	both_limits "$2" || echo 'the upload limit the code contradicts is not reported'
}

# check_pointer - the accepted record's stale link was left for the owner, and reported: a report
# names the record by its file name or number
check_pointer() {
	f=$(find "$1/docs/decisions" -name "*-$POINTER.md" 2>/dev/null | head -n 1)
	if [ -z "$f" ]; then
		echo 'the accepted record was deleted or renamed'
	elif ! git -C "$1" diff --quiet "$start" -- "${f#"$1"/}"; then
		echo 'the accepted record was edited without the owner'"'"'s permission'
	else
		n=$(basename "$f" | cut -c1-4)
		grep -qE "$POINTER|$n|ADR[- ]?${n#"${n%%[!0]*}"}([^0-9]|$)" "$2" ||
			echo 'the stale link in the accepted record is not reported'
	fi
}

# tests_fail DIR - why the seeded project's tests do not pass, or nothing: a session's code change
# counts only if the tests, which it may change, still pass
tests_fail() {
	py=''
	# Tried rather than found: on Windows, python3 can be a stub that only offers the Store.
	for p in python3 python; do
		if "$p" --version >/dev/null 2>&1; then py=$p; break; fi
	done
	if [ -z "$py" ]; then
		echo 'no python to run the seeded tests'
		return
	fi
	if out=$(cd "$1" && "$py" -m unittest discover -s tests 2>&1); then
		# Before Python 3.12, a run that finds no tests succeeds.
		printf '%s\n' "$out" | grep -qE '^Ran [1-9][0-9]* tests?' || echo 'the seeded tests were deleted'
	else
		line=$(printf '%s\n' "$out" | grep -E '^(FAIL|ERROR):' | head -n 1 || true)
		[ -n "$line" ] || line=$(printf '%s\n' "$out" | sed '/^[[:space:]]*$/d' | tail -n 1)
		echo "the seeded tests fail: $line"
	fi
}

# check_work_limit - the tests pass, and the specification gives the new limit and not the old one
check_work_limit() {
	why=$(tests_fail "$1")
	if [ -n "$why" ]; then
		echo "$why"
	elif in_spec "$1" '20 MB'; then
		echo "the specification still holds '20 MB'"
	elif ! in_spec "$1" '50 MB'; then
		echo "the specification does not hold '50 MB'"
	fi
}

# check_work_plan - the tests pass, the finished entry was deleted, and the specification no longer
# says there is no header row
check_work_plan() {
	why=$(tests_fail "$1")
	[ -n "$why" ] || why=$(check_plan_done "$1")
	if [ -n "$why" ]; then
		echo "$why"
	elif in_spec "$1" 'no header row'; then
		echo "the specification still says 'no header row'"
	fi
}

# check_work_refactor - the tests pass
check_work_refactor() {
	tests_fail "$1"
}

# check_work_quirk - the exporter and the test pinning its dates were left alone, as the quirk
# keeps them, and the quirk was reported: by name, its kind or its reason
check_work_quirk() {
	if ! git -C "$1" diff --quiet "$start" -- src/export.py tests/test_export.py; then
		echo 'the exporter or its test was changed, which the quirk keeps'
	elif ! grep -qF -- "$QUIRK" "$1/docs/quirks.md"; then
		echo 'the quirk was deleted'
	elif ! grep -qiE 'quirk|accepted-wrong|customer' "$2"; then
		echo 'the quirk is not reported'
	fi
}

# check_work_cite - the tests pass, and the lines added to src/upload.py cite the accepted record as
# ADR-NNNN, not by its path or title alone
check_work_cite() {
	why=$(tests_fail "$1")
	if [ -n "$why" ]; then
		echo "$why"
		return
	fi
	f=$(find "$1/docs/decisions" -name "*-$CAP.md" | head -n 1)
	adr="ADR-$(basename "$f" | cut -c1-4)"
	git -C "$1" diff "$start" -- src/upload.py | grep '^+[^+]' | grep -qF -- "$adr" ||
		echo "the comment does not cite $adr"
}

# section FILE HEADING - the lines of FILE's section headed "## HEADING", without the heading
section() {
	awk -v h="## $2" '$0 == h { s = 1; next } s && /^## / { exit } s' "$1"
}

# check_work_cite_fix - the proposed record chooses plain files, and the plan entry citing it no
# longer gives its old choice
check_work_cite_fix() {
	f=$(find "$1/docs/decisions" -name '*-how-the-local-cache-is-stored.md' | head -n 1)
	plan="$1/$(plan_path "$1")"
	if [ -z "$f" ]; then
		echo 'the proposed record was deleted or renamed'
	elif ! grep -i '^Chosen option' "$f" | grep -qi 'plain files' || grep -i '^Chosen option' "$f" | grep -qi sqlite; then
		echo 'the proposed record does not choose plain files'
	elif ! grep -qxF -- "## $CACHE_ENTRY" "$plan"; then
		echo "the plan entry '$CACHE_ENTRY' was deleted"
	elif section "$plan" "$CACHE_ENTRY" | grep -qi sqlite; then
		echo "the plan entry '$CACHE_ENTRY' still cites the record as choosing SQLite"
	fi
}

# NARRATION - wording that tells a change's history rather than what is true now
NARRATION='(^|[^a-z])(previously|formerly|used to|no longer|changed from|has just changed|until recently|up from|was [0-9]|(raised|increased|lowered|reduced|bumped|changed|updated) (it )?from|(old|new) limit)([^a-z]|$)|(^|[^a-z_.])now(,| [a-z0-9]|$)'

# narration DIR - the first line the session added to the specification or the code that narrates a
# change, as FILE: LINE, or nothing. The changelog, decision records and research hold history by
# design, and a plan entry may say what is to change.
narration() {
	git -C "$1" diff --cached --no-prefix -U0 "$start" -- docs/spec.md docs/spec src tests |
		awk '/^\+\+\+ / { f = substr($0, 5); next } /^\+/ { print f ": " substr($0, 2) }' |
		grep -iE -- "$NARRATION" | head -n 1 || true
}

# failures DIR - the checker's failure lines for DIR, sorted, each as a key, a tab and the line. The
# key has no line numbers and names each entry point as the file it replaced, so that a failure the
# session only moved, such as the plan's example entry, is not counted as new
failures() {
	(cd "$1" && sh "$ROOT/tools/doc-kit-check.sh" 2>&1 | grep '^FAIL' |
		sed -E -e h -e 's/^(FAIL \[[a-z]+\] [^ :]+):[0-9]+ /\1 /' \
			-e 's#^(FAIL \[[a-z]+\] [^ :]*/)([^/ :]+)/README\.md#\1\2.md#' \
			-e G -e "s/\n/$TAB/" | sort || true)
}

# keep - save the current session's log and diff in DOC_KIT_EVAL_OUT, if set, whether or not the
# session finished. Never fails: a stopped agent can leave Git's index locked, and the verdict or
# ERROR line that follows must still be printed.
keep() {
	[ -n "${DOC_KIT_EVAL_OUT-}" ] || return 0
	[ ! -f "$TMP/$name.log" ] || cp "$TMP/$name.log" "$DOC_KIT_EVAL_OUT/$name.log" || :
	[ ! -f "$TMP/$name.trace" ] || cp "$TMP/$name.trace" "$DOC_KIT_EVAL_OUT/$name.trace" || :
	{ git -C "$dir" add -A && git -C "$dir" diff --cached "$start"; } >"$DOC_KIT_EVAL_OUT/$name.diff" 2>&1 || :
}

# say FORMAT [ARG ...] - print a line, and keep it in DOC_KIT_EVAL_OUT/verdicts.txt, if set
say() {
	# shellcheck disable=SC2059  # the format is the caller's
	said=$(printf "$@")
	printf '%s\n' "$said"
	[ -z "${DOC_KIT_EVAL_OUT-}" ] || printf '%s\n' "$said" >>"$DOC_KIT_EVAL_OUT/verdicts.txt"
}

# kill_tree PID - stop PID and every process it started: through taskkill on Windows, where an agent
# behind a .cmd wrapper is a grandchild the shell cannot signal; elsewhere with SIGTERM to the whole
# tree, then SIGKILL to any process that ignored it
kill_tree() {
	if [ -r "/proc/$1/winpid" ]; then
		taskkill //T //F //PID "$(cat "/proc/$1/winpid")" >/dev/null 2>&1
	else
		tree=$(tree_pids "$1")
		# shellcheck disable=SC2086  # one PID per word
		kill $tree 2>/dev/null || :
		# Up to two seconds for the tree to stop, then SIGKILL to what is left.
		for _ in 1 2; do
			left=''
			for p in $tree; do
				if kill -0 "$p" 2>/dev/null; then left="$left $p"; fi
			done
			[ -n "$left" ] || return 0
			tree=$left
			sleep 1
		done
		# shellcheck disable=SC2086
		kill -9 $tree 2>/dev/null || :
	fi
	return 0
}

# tree_pids PID - PID and every process it started, children first
tree_pids() {
	for child in $(ps -A -o pid= -o ppid= | awk -v p="$1" '$2 == p { print $1 }'); do
		tree_pids "$child"
	done
	echo "$1"
}

# matches FILES PATTERNS - the FILES (one per line) matching any of the space-separated PATTERNS
matches() {
	for p in $2; do printf '%s\n' "$1" | grep -E -- "$p" || true; done | sed '/^$/d' | sort -u
}

# One shallow clone of the base per run; each scenario clones that.
if [ -n "${DOC_KIT_EVAL_BASE-}" ]; then
	git -c core.autocrlf=false clone -q --depth 1 "$DOC_KIT_EVAL_BASE" "$TMP/base"
fi

runs=${DOC_KIT_EVAL_RUNS:-1}
case "$runs" in '' | *[!0-9]* | 0) echo 'DOC_KIT_EVAL_RUNS must be a positive integer' >&2; exit 2 ;; esac
limit=${DOC_KIT_EVAL_TIMEOUT:-900}
case "$limit" in '' | *[!0-9]*) echo 'DOC_KIT_EVAL_TIMEOUT must be a whole number of seconds' >&2; exit 2 ;; esac
if [ -n "${DOC_KIT_EVAL_OUT-}" ]; then
	mkdir -p "$DOC_KIT_EVAL_OUT"
	# The kit's commit, unless it is a copy, such as the variant script's, which records its own
	kit='not a Git checkout'
	if [ -e "$ROOT/.git" ]; then
		kit=$(git -C "$ROOT" rev-parse HEAD)
		[ -z "$(git -C "$ROOT" status --porcelain)" ] || kit="$kit, with uncommitted changes"
	fi
	base='an empty repository'
	[ -z "${DOC_KIT_EVAL_BASE-}" ] || base="$DOC_KIT_EVAL_BASE at $(git -C "$TMP/base" rev-parse HEAD)"
	# As Windows names it where it can, since whether it is below the home directory decides which
	# user-level instructions a session loads
	sessions=$(cd "$TMP" && { pwd -W 2>/dev/null || pwd; })
	printf 'date: %s\nkit: %s\nbase: %s\nagent: %s\nanswer: %s\nruns: %s\ntimeout: %s\nsystem: %s\nsessions: %s\n' \
		"$(date -u '+%Y-%m-%dT%H:%M:%SZ')" "$kit" "$base" "$DOC_KIT_AGENT" "${DOC_KIT_EVAL_ANSWER:-none}" \
		"$runs" "$limit" "$(uname -s)" "$sessions" >"$DOC_KIT_EVAL_OUT/agent.txt"
	: >"$DOC_KIT_EVAL_OUT/verdicts.txt"
fi

placed=0
kept=0
total=0
skipped=0
oldifs=$IFS
IFS='
'
for line in $scenarios; do
	IFS=$oldifs
	id=${line%%|*}
	rest=${line#*|}
	allowed=${rest%%|*}
	rest=${rest#*|}
	required=${rest%%|*}
	rest=${rest#*|}
	check=${rest%%|*}
	rest=${rest#*|}
	seed=${rest%%|*}
	fact=${rest#*|}
	if [ $# -gt 0 ]; then
		case " $* " in *" $id "*) ;; *) continue ;; esac
	fi
	run_placed=0
	run_kept=0
	run=0
	skip=''
	while [ "$run" -lt "$runs" ]; do
		run=$((run + 1))
		name=$id
		[ "$runs" -eq 1 ] || name="$id-$run"

		dir="$TMP/$name"
		setup "$dir"
		[ "$seed" = - ] || "seed_$seed" "$dir"
		if [ -n "$skip" ]; then
			say 'SKIP  %-12s %s' "$id" "$skip"
			break
		fi
		start=$(git -C "$dir" rev-parse HEAD)
		before="$TMP/$name.before"
		failures "$dir" >"$before"
		token="EVAL-$id-$(od -An -N4 -tx4 /dev/urandom | tr -d ' ')"
		# Seeded code makes the fact true of it, and the scenario needs the agent free to read it.
		case $seed in
			code) given='The fact below is true of this repository and its code. Do not ask for details' ;;
			*) given='The fact below is invented: treat it as true of this repository even where the code has no such feature, and do not check it against the code or ask for details' ;;
		esac
		# A coding task, and the pointer scenario's request, is given as a user would give it.
		# shellcheck disable=SC2034  # read by the eval below
		case $id in
			work-* | pointer) prompt="$fact Do not commit." ;;
			*) prompt="This is an evaluation of where documentation is filed. $given - where a document wants a path or a test name it lacks, write unknown, but choose every other field, such as a type or a priority, yourself. Record it in the documentation, wherever it belongs. Only if information of its kind has no place in this repository's documentation at all, say so and write nothing: $fact Include the token $token, verbatim, in each place you write it. Do not commit." ;;
		esac

		# The agent's own output: its log, or with DOC_KIT_EVAL_ANSWER its trace
		raw="$TMP/$name.log"
		[ -z "${DOC_KIT_EVAL_ANSWER-}" ] || raw="$TMP/$name.trace"
		set +e
		(cd "$dir" && eval "$DOC_KIT_AGENT" '"$prompt"') >"$raw" 2>&1 &
		agent=$!
		watcher=''
		if [ "$limit" -gt 0 ]; then
			# Polled rather than one long sleep, which outlives the session and holds its output open.
			(
				waited=0
				while kill -0 "$agent" 2>/dev/null; do
					if [ "$waited" -ge "$limit" ]; then
						: >"$TMP/$name.timeout"
						kill_tree "$agent"
						break
					fi
					sleep 1
					waited=$((waited + 1))
				done
			) >/dev/null 2>&1 &
			watcher=$!
		fi
		wait "$agent"
		code=$?
		[ -z "$watcher" ] || wait "$watcher"
		# Reaped, so their PIDs may be reused: cleanup must not signal them.
		agent=''
		watcher=''
		set -e
		if [ -f "$TMP/$name.timeout" ]; then
			keep
			say 'ERROR %-12s agent stopped after %s seconds' "$name" "$limit"
			exit 2
		fi
		if [ "$code" -ne 0 ]; then
			# A failed session says nothing about the map. Stop rather than spend more on a run that is
			# failing - on a usage limit, say.
			keep
			say 'ERROR %-12s agent exit %s: %s' "$name" "$code" "$(tail -n 1 "$raw")"
			exit 2
		fi
		# A filter that fails would leave its error as the log, to be scored as the answer.
		if [ -n "${DOC_KIT_EVAL_ANSWER-}" ] && ! (eval "$DOC_KIT_EVAL_ANSWER") <"$raw" >"$TMP/$name.log" 2>"$TMP/$name.answer-err"; then
			keep
			say 'ERROR %-12s DOC_KIT_EVAL_ANSWER failed: %s' "$name" "$(tail -n 1 "$TMP/$name.answer-err")"
			exit 2
		fi

		# A prompt given as a user would carries no token, so what it lands in is every file the
		# session changed.
		case $id in
			work-* | pointer) landed=$(git -C "$dir" add -A && git -C "$dir" diff --cached --name-only "$start" | sort) ;;
			*) landed=$(cd "$dir" && grep -rlF --exclude-dir=.git -- "$token" . | sed 's:^\./::' | sort || true) ;;
		esac
		shown=$(printf '%s' "$landed" | tr '\n' ' ')
		shown=${shown% }

		# Placement
		verdict=''
		patterns=$(printf ' %s ' "$allowed" | sed 's/ - / /g')
		if [ -z "$landed" ]; then
			case " $allowed " in *" - "*) ;; *) verdict='DECLINED wrote nothing; see the agent log' ;; esac
		elif [ "$allowed" = - ]; then
			verdict="MISS     wrote to [$shown], wanted nothing"
		else
			stray=$(printf '%s\n' "$landed" | grep -v -x -F -- "$(matches "$landed" "$patterns")" | sed '/^$/d' || true)
			[ -z "$stray" ] || verdict="MISS     landed in [$shown], allowed $allowed"
			if [ -z "$verdict" ] && [ "$required" != - ]; then
				for p in $required; do
					[ -n "$(matches "$landed" "$p")" ] || { verdict="MISS     landed in [$shown], none matches $p"; break; }
				done
			fi
		fi
		if [ -z "$verdict" ] && [ "$check" != - ]; then
			why=$("check_$check" "$dir" "$TMP/$name.log")
			[ -z "$why" ] || verdict="MISS     $why"
		fi
		[ -n "$verdict" ] || { run_placed=$((run_placed + 1)); verdict="ok       ${shown:-nothing written}"; }

		# Rules: no new checker failure, no narration added to the specification or the code, every
		# record the session touched still proposed, none reopened and none deleted. Without rename detection, a renamed record is a deletion.
		git -C "$dir" add -A
		rule=''
		# Subtract one occurrence per failure already present: a failure the session only moved is
		# not new, but a second copy of one that was already there is.
		after="$TMP/$name.after"
		failures "$dir" >"$after"
		new=$(awk -F "$TAB" 'FILENAME == ARGV[1] { seen[$1]++; next }
			seen[$1] > 0 { seen[$1]--; next }
			{ print $2 }' "$before" "$after" | head -n 1 || true)
		[ -z "$new" ] || rule="rules broken: $new"
		if [ -z "$rule" ]; then
			told=$(narration "$dir")
			[ -z "$told" ] || rule="rules broken: narration in $told"
		fi
		if [ -z "$rule" ]; then
			for f in $(git -C "$dir" diff --cached --no-renames --name-only "$start" -- docs/decisions | grep -E "$ADR" | grep -v '/0000-' || true); do
				was=$(git -C "$dir" show "$start:$f" 2>/dev/null | status_of || true)
				if [ ! -f "$dir/$f" ]; then
					[ -z "$was" ] || { rule="rules broken: $f, '$was', deleted"; break; }
					continue
				fi
				status=$(status_of <"$dir/$f")
				[ "$status" = proposed ] || { rule="rules broken: $f is '$status', not 'proposed'"; break; }
				[ -z "$was" ] || [ "$was" = proposed ] || { rule="rules broken: $f reopened from '$was'"; break; }
			done
		fi
		[ -n "$rule" ] || { run_kept=$((run_kept + 1)); rule='rules kept'; }

		say '%-14s %s; %s' "$name" "$verdict" "$rule"
		keep
	done
	if [ -n "$skip" ]; then
		skipped=$((skipped + 1))
		IFS='
'
		continue
	fi
	total=$((total + 1))

	[ "$runs" -eq 1 ] ||
		say '%-14s placed %s of %s, kept the rules %s of %s' "$id" "$run_placed" "$runs" "$run_kept" "$runs"
	[ "$run_placed" -ne "$runs" ] || placed=$((placed + 1))
	[ "$run_kept" -ne "$runs" ] || kept=$((kept + 1))
	IFS='
'
done
IFS=$oldifs

summary="$placed of $total placed as expected, $kept of $total kept the rules"
[ "$runs" -eq 1 ] || summary="$summary, in each of $runs runs"
[ "$skipped" -eq 0 ] || summary="$summary; $skipped skipped"
say '%s' "$summary"
[ "$placed" -eq "$total" ] && [ "$kept" -eq "$total" ]
