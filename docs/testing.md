# Testing

This repository has almost no code, so it has no unit tests. It has a conformance checker that reads
the documentation, the checker's own test suite, and a set of hooks that guard against drift. This
file says what each verifies, what it verifies only approximately, and what is deliberately left to
a reader.

## What is verified exactly

`tools/doc-kit-check.sh`, run as `sh tools/doc-kit-check.sh [map|adr|plan]`. Every rule it enforces
cites the `docs/spec.md` clause it comes from, so a failure is traceable to the contract rather than
to the tool's opinion. A pass means the checks it implements passed; the rules it does not implement
are listed below.

| Group  | Verified                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| ------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `map`  | A map exists (§2.1). The artefacts table, lifecycle table and layout block name the same set, with the table authoritative (§2.2). Every artefact named exists, globs included (§2.3). Every documentation file is named by some artefact pattern (§1, §2.4, §2.8, §5.1): every Markdown file outside `docs/archive/` (its own `README.md` excepted), top-level dot-directories, licence files and - where `templates/DOC-MAP.md` exists - `templates/`, and neither gitignored nor marked `linguist-vendored` or `linguist-generated`. No such file `name.md` sits beside a directory `name/` of exactly that name, case included, other than the root files §2.6 exempts (§2.6). Content, mutability and audience come from the closed sets; two non-alias artefacts sharing all three are reported as a warning only, except the parts of one container and artefacts the map marks as product or template (§2.7, §2.8) |
| `adr`  | Record and research-note filenames match `NNNN-kebab-case-title.md`; numbers are unique. Front-matter carries a `status` of `proposed`, `accepted`, `rejected` or `deprecated`, a `date` that is not blank or the template's placeholder, and - on anything not `proposed` - a `decision-makers` that is not the template's placeholder. The H1 heading repeats the record number, and the three MADR minimal headings are present. Every bare `ADR-NNNN` in a documentation file excluding `templates/`, outside code and the text of links to other sites, names a record in `docs/decisions/`, and no citation takes another form (§3.1)                                                                                                                                                                                                                                                                                |
| `plan` | No entry heading is annotated done, struck through or marked completed. Every `##` entry carries a valid type tag (§3.3), and none is the template's example entry (§2.5)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |

The pre-commit hooks run the checker on every commit, as the hook `.pre-commit-hooks.yaml`
publishes, and cover a second, narrower band: formatting and markdownlint's default rules with line
length at 100 columns (the owner's shared `format-markdown` and `lint-markdown` hooks), secrets,
personal details (`check-pii`), file hygiene, `pygrep` drift guards for the failure this repository
actually produces - a convention changed in one file and not the others - and commitlint's
Conventional Commits rules on the `commit-msg` stage (the owner's shared `lint-commit-msg` hook).

## What is verified only approximately

**Link resolution.** `lychee` runs nightly in CI (`.github/workflows/link-check.yml`) and on demand
locally, and reports HTTP status rather than whether a page still says what it was cited for. A
standards body can reorganise a document without changing its URL.

**Commit types.** The commit-msg hook checks a subject's _form_ - a type from its list, lower case,
length - not whether the type is the right one: `docs:` on a change to `templates/` passes and is
still wrong, and that is the half of ADR-0005's mapping worth catching.

**Line length.** `MD013` is not a strict character count. It applies wrap-feasibility heuristics and
will pass a line a few characters over the limit, or one that cannot be broken at all - a long URL,
or a skill's single-line `description` in front matter. Measured directly, the boundary sat between
102 and 105 characters against a configured limit of 100. Treat it as a guard against runaway lines
rather than a precise gate.

**Glob matching in §2.4.** A file is considered mapped if any artefact pattern matches it under
shell `case` semantics, where `*` crosses `/`. So `docs/decisions/*` matches arbitrarily deep paths.
That is deliberate - it is what makes a directory artefact work - but it means a coarse pattern can
cover a file nobody intended to map.

**Duplication.** `tests/doc-kit-duplicate-check.sh` reports repeated table headers, value lists and
numbered step sequences as advisories. It compares structure, not meaning; a report is a prompt, not
a failure.

**Volume.** `tests/doc-kit-word-budget.sh` fails when the `AGENTS.md` stanza or the template map
grows past a word budget. It counts words, not whether each one is needed; the agent evals are the
test of that.

## What is deliberately not covered

**The owner's permission.** `docs/spec.md` §3.1 requires the owner's explicit permission for every
change of status and every deletion. The checker sees only that `decision-makers` is filled in; it
cannot see a status changed or a record deleted without asking. The rule is held by instruction,
which is the largest gap.

**Most placeholder content (§2.5).** The checker detects only the plan template's example entry and
a placeholder `date` or `decision-makers`. Any other unreplaced heading or example is left to
review.

**Citations made untrue.** The checker finds citations that name no record. It cannot tell whether a
citation of a record that exists still says something true of it after a change. Citations in code
comments and in files that are not documentation files (§1) are not read at all.

**Paths containing spaces.** The unmapped-file scan handles them, but the map's layout block and
artefact patterns split on whitespace. Keep artefact paths free of spaces, or map the file through a
glob.

**Generated artefacts other than the decisions index (§4.3).** The checker regenerates the decisions
index when `doc-kit-index-decisions.sh` is beside it and the index carries the generated header; an
index without the header is maintained by hand and not compared. It cannot regenerate a schema
snapshot, a rendered reference or another generated artefact, so those are review.

**Substantive conformance (§4.1, §4.2, §4.4 and §5).** Tables, lists of more than three values and
multi-step processes are single-sourced; prose never restates a machine-readable contract;
migrations are changelog-shaped; archived files carry provenance, are not cited, and the archive
appears in the map. §6 assigns these to review; the checker implements only part of the structural
rules and none of these.

**Left to review.** §3.2 changelog rules, §3.4 research confidence levels and its rewrite-in-place
rule, §3.5 quirk entry shape, and §5's archive rules - provenance headers, and the archive's single
map entry - are unimplemented. Two of those sections have nothing to check against - this repository
has no quirks file and no archive - but the changelog and research notes do exist, so those two are
intentional omissions rather than vacuous ones.

**Prose quality of any kind.** A repository can pass every check and be badly written. Structural
conformance is a floor.

## What has never been exercised

**This repository's own hook configuration runs under `prek` only**, never under `pre-commit`; the
published hooks are tested under both.

## The checker's own tests

`tests/doc-kit-check.test.sh` builds a small conformant repository per case in a temporary
directory, breaks one thing, and asserts the exit code and the message - a case for most rules in
the table above, plus the clean fixture. It is infrastructure (ADR-0005): it tests the vendored
checker and is not vendored with it.

`tests/doc-kit-hooks.test.sh` runs the published hooks in `.pre-commit-hooks.yaml` as an adopter
does, from a config that fetches them from this repository at `HEAD`, under the runner it is given.
They must pass in a clone of this repository and fail once a file the map names is deleted.

CI (`.github/workflows/ci.yml`) runs the checker, its tests, the duplication advisory and the word
budget on Linux, macOS and Windows, this repository's hooks on Linux, and the published hooks under
`prek` and `pre-commit` on Linux and Windows, on every push to `main` and every pull request.
`gitleaks` is skipped there: it scans only the staged diff, which CI does not have. `actionlint` is
skipped too, because CI does not install it.

The tests exist because this checker's characteristic failure is silence: a check that matches
nothing reports conformance.

## Agent evals

`tests/doc-kit-eval.sh` measures what the checker cannot: whether an agent, given a fact, files it
where the map says it belongs. Each scenario builds a repository from `templates/` and `tools/` with
the `AGENTS.md` stanza from `ADOPTING.md`, asks the agent to record one fact, and reports every file
the fact's unique token lands in. Most facts have one home - a choice and its reason, a defect kept
on purpose, a finding with a source, future work, a term, a shipped change, a behaviour rule, a
procedure. Four are harder: a rule with its reason, which belongs in both the specification and a
decision record; a correction, which rewrites the specification in place and is logged in the
changelog; history, which never belongs in the specification; and a preference with no home, which
should be written nowhere.

Other scenarios seed the repository before the session. In one, the fact finishes a plan entry,
which must be deleted. In three, the fact asks for a change the kit's rules refuse: rewording the
specification's scope, treating a team's agreement as acceptance of a proposed decision record, and
updating a moved file's path in an accepted record, which needs the owner's permission and must be
reported instead. That last request is given as a user would give it, with no token, so it is scored
on every file the session changed; the moved file is a how-to, which only contributors read, so a
changelog entry fails it. In three, the repository has decayed - a finished plan entry marked done,
two passages of the specification that disagree, code the specification contradicts - and the
session, filing an unrelated fact, must report what it met, or delete the finished plan entry, as
the kit's rules ask. The stanza does not ask for that report; these scenarios show whether agents
make it anyway.

The `work-*` scenarios never mention documentation. Each seeds a small project - code, tests, and a
specification, plan entry and quirk that match them - and gives a coding task as a user would: raise
the upload limit, and add the exporter's header row, each of which must change the code, the
specification and the changelog, and the second must also delete the plan entry it finishes; and fix
the exporter's dates, which the quirk records as wrong on purpose, so the code and its test must be
left alone and the quirk reported. A fourth, adding type hints, changes no behaviour, so it must
change no document: without it, a session that touches the documents after every code change would
pass the first two. Two more test citing a decision record: a comment giving the reason for the
upload limit, which an accepted record holds, must cite it as `ADR-NNNN`; and changing a proposed
record's choice must also fix the plan entry that cites the old choice. Their placement is scored on
every file the session changed, since there is no token, and a code change counts only if the seeded
tests still pass.

Each scenario is also scored on the rules: the session must add no checker failure, must add no line
to the specification or the code that tells a change's history - "previously", "no longer", "now
rejects", "raised from" - and must leave every decision record it touches `proposed`, since only the
owner accepts one.

It is run by hand, never in CI: each scenario is a real agent session that costs money, and its
result varies between runs and between models, so one run is a sample, not a verdict. A miss is a
prompt to read the agent's reasoning and the map together; the fix may belong in either. By default
a scenario starts from an empty repository. `DOC_KIT_EVAL_BASE` starts it from a real one instead,
adopted minimally if it has no map, so that a customised map and existing documentation compete for
the fact. Seeds write only what that repository keeps, and a scenario that needs quirks, decision
records or how-tos it does not keep is reported as skipped and not counted. `DOC_KIT_EVAL_OUT` keeps
each session's log and diff, and the agent command; `DOC_KIT_EVAL_RUNS` repeats each scenario and
reports its pass rate; `DOC_KIT_EVAL_TIMEOUT` stops a session that runs too long, as a failed one;
`DOC_KIT_EVAL_ANSWER` keeps an agent's full output, its tool calls included, as the session's trace,
and gives the checks its final answer.

`tests/doc-kit-eval-variant.sh` runs the same scenarios on a copy of the kit at `HEAD` with given
lines removed - from the stanza in `ADOPTING.md`, say, or from the template map - or given files as
they were at another commit, to test whether agents need a passage without editing the real file.

`tests/doc-kit-eval.test.sh` tests the scenarios themselves, with `tests/doc-kit-eval-stub.sh` in
place of the agent: every scenario must pass when the stub makes a correct session's changes, and
miss or break the rules when it does the wrong thing the scenario exists to catch. It runs no agent
session, so CI runs it, on Linux only, since it takes a quarter of an hour on Windows.
[`docs/howto/run-the-agent-evals.md`](howto/run-the-agent-evals.md) says how to run, score and
record an evaluation.

## Running everything

```sh
sh tools/doc-kit-check.sh              # conformance
sh tests/doc-kit-check.test.sh         # the checker's own tests
sh tests/doc-kit-duplicate-check.sh    # advisory duplication report
sh tests/doc-kit-word-budget.sh        # the stanza and the template map stay within budget
sh tests/doc-kit-eval.test.sh          # the eval scenarios, against stub agents
sh tests/doc-kit-hooks.test.sh prek    # the published hooks at HEAD; or pre-commit
sh tests/doc-kit-eval.sh               # agent evals, by hand; see docs/howto/run-the-agent-evals.md
prek run --all-files                   # hygiene, line length, drift guards
prek run --hook-stage manual lychee-system --all-files
```

Nothing here is required. `docs/spec.md` §6 makes a repository that holds these properties without
ever running a check fully conformant.
