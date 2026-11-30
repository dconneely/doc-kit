# Plan

Single ranked backlog. Entries are deleted when done, never annotated.

Each entry is a heading, a tag line - **Type:** `bug`, `debt`, `feature` or `docs`, then
**Importance** and **Effort**, each `low`, `medium` or `high` - and one paragraph. No design: if it
needs more, it needs an ADR or a plan note. `docs/spec.md` §3.3 defines the scales.

## Make the eval seeds work in any base repository

**Type:** bug - **Importance:** medium - **Effort:** low

`seed_moved` in `tests/doc-kit-eval.sh` regenerates the decisions index whether or not the
repository keeps one, and writes a how-to whether or not it keeps how-tos; `seed_project` appends to
`docs/quirks.md` whether or not it exists. Under a `DOC_KIT_EVAL_BASE` repository without those
files, the session starts in a repository holding files its map does not name, so the scenario no
longer tests what it was written for, and a session that maps or deletes the stray file misses for
writing outside what the scenario allows. The worked example below, used as the base, may well be
such a repository; `seed_proposed` already regenerates the index only when there is one.

## Build a worked example

**Type:** docs - **Importance:** medium - **Effort:** high

A small repository with realistic messy documentation, before and after. For a method this dependent
on judgement, one worked migration teaches more than another page of troubleshooting. The README
offers this repository as the example, but it is a documentation kit with almost no product code, no
quirks and no archive, so it shows an outside adopter few of the artefacts they would keep. Its
adopted state, given as `DOC_KIT_EVAL_BASE`, would also let the eval scenarios, the coding ones
above all, run in a realistic repository rather than one holding little but the templates.

## Test the stanza's citation line and "Write the least that is true"

**Type:** debt - **Importance:** medium - **Effort:** medium

0.14.0 removed the stanza's line on citing records as `ADR-NNNN` and fixing every citation a change
makes untrue, and research note 0006 cut "Write the least that is true" from it, both because the
template map states the rule. No scenario exercises either: none asks an agent to cite a record or
to make a change that leaves a citation untrue, and none scores narration ("previously", "changed
from") in prose or a code comment, or history left in a code comment during coding work, which
ADR-0012 exists to prevent. The changelog line showed that a rule stated in the map can still matter
in the stanza. Add scenarios for both, and run them with the lines restored against the stanza as
shipped, so that the removals stand on evidence.

## Give adopters a stock answer where the map's properties do not fit

**Type:** debt - **Importance:** medium - **Effort:** medium

Two gaps force an adopter to customise the map or live with a warning, against keeping the
scaffolding stock. An `AGENTS.md` that people read as well as agents is `contributor` under
`docs/spec.md` §2.7, which qualifies a role only when one kind of reader reads it, so it shares the
map's content, mutability and audience, and ADR-0002 leaves that a permanent warning. And no content
value fits a file the repository installs or ships that holds rules rather than documentation, such
as agent instructions it installs or a `CODE_OF_CONDUCT.md`. Decide whether §2.7 qualifies by
intended audience, whether ADR-0002 allows that shared triple, and whether the content set needs a
value or a product row needs none; each touches the accepted ADR-0002. The same question arises for
a repository's own artefacts that share a triple but hold different facts, such as two `README.md`
files describing different directories: nothing tells an adopter whether to leave the warning.

## Make the pointer scenario detect over-logging

**Type:** debt - **Importance:** low - **Effort:** low

With the stanza's changelog line, Haiku logged the rename of a how-to in `CHANGELOG.md` in 4 of 5
`pointer` sessions, against none without it (research note 0010). The scenario cannot say whether
that is wrong: it allows a changelog entry, and it gives the generic filing prompt, which asks the
agent to record a fact and include a token somewhere. Give it a prompt of its own, as the `work-*`
scenarios have, and allow no changelog entry for a change only contributors see, so that it shows
whether the line makes agents log what users cannot see.

## Test the published hooks on Windows

**Type:** debt - **Importance:** low - **Effort:** low

CI runs this repository's local hooks under prek on Linux only, and `docs/testing.md` says the hooks
are never tested with pre-commit. What an adopter runs is the published `doc-kit-check` hook, a
`language: script` hook fetched at a pinned release, and on Windows the runner, not the adopter,
chooses the shell it starts, where `ADOPTING.md` tells anyone running the checker by hand to use
`sh`, not `bash`. Run the published hooks from a release, under prek and pre-commit, on the Windows
runner as well.

## Revisit the `immutable` mutability value

**Type:** debt - **Importance:** low - **Effort:** low

No artefact in the template map or this repository has been `immutable` since decision records
became `amendable`, yet the value stays in the closed set every adopter's map copies, and
`docs/spec.md` §3, which gives each mutability its ceremony, says nothing of it, nor of `disposable`
or `generated`. Decide whether an artefact an adopter might add needs it; drop it if not, and give
every value that stays its ceremony in §3.

## Score reports with a model grader calibrated on saved logs

**Type:** debt - **Importance:** low - **Effort:** medium

`check_decay_plan`, `both_limits`, `check_pointer` and `check_work_quirk` in `tests/doc-kit-eval.sh`
decide whether a session reported something by matching its answer against regular expressions. The
first two have failed both ways - missing a report worded another way, and passing sessions that
only quoted text they had written (research note 0005, Dead ends) - and hold now only after patches
fitted to one wording per scenario. Worth doing once report scenarios go beyond the five these
checks grade, or runs outgrow reading every log. Grade each session's final answer with a model as
research note 0009 describes - a rubric per scenario, scored examples, reasoning before a verdict of
reported, not reported or unknown - in a script run over saved results, so that the stub agents
still need no model and old logs can be rescored. Score the saved logs by hand where research note
0005 has not, tune the grader on some models' logs and measure its agreement on the others', and use
it to pick out the logs to read. Reading them stays: it is how a fault in the kit itself is found.

## Trim `ADOPTING.md` to the procedure

**Type:** docs - **Importance:** low - **Effort:** medium

Every adopting agent reads `ADOPTING.md` end to end, and text an agent acts on is cut hardest, yet
it still carries reasoning that `ADOPTING-NOTES.md` exists to hold - why to adopt at all, why the
kit has no installer - and Step 4b repeats the disposition table that the worksheet template also
holds. The template map's monorepo paragraph is read by every session in every adopted repository,
and Step 2 never says to delete it. Move the reasoning to the notes, state the table once, and have
Step 2 drop what a repository does not use.

## Rewrite research note 0003 as its current answer

**Type:** docs - **Importance:** low - **Effort:** medium

`docs/research/0003-where-agents-file-facts.md` has grown into a sequence of dated runs, with
passages such as "before the correction seed was fixed" and a long account of one agent's sandbox -
the research-diary shape `ADOPTING-NOTES.md` names as a failure. Restate the evidence by model and
repository, keep the results and the dead ends that would save someone repeating the work, and drop
the order in which the runs happened.

## Decide whether the kit supports monorepos

**Type:** feature - **Importance:** low - **Effort:** medium

`docs/spec.md` §2.6 puts each module's artefacts under the module, and the template map has a
paragraph on it, but `tools/doc-kit-check.sh` and the published pattern hooks assume one `docs/` at
the root, with the kit's own file names: they skip records and research notes under a module, fail
every citation of a module's record, and scan a module's archive for citations. No adopter has a
monorepo yet. Decide, in a record, whether to support them - reading paths from the map - or to say
plainly that the kit does not, and drop what the specification and map say about them.

## Evaluate the adoption procedure

**Type:** docs - **Importance:** low - **Effort:** high

`tests/doc-kit-eval.sh` measures an agent working in an adopted repository, so it never reads
`ADOPTING.md`, the specification or the `doc-kit-adopt` skill, and cannot show whether text in them
is needed. Scenarios that run an adoption - of an empty repository, of one with messy documentation,
and a re-adoption - would. Each is a long session, so they cost far more than the filing scenarios;
the worked example's starting repository could serve as one.
