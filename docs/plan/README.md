# Plan

Single ranked backlog. Entries are deleted when done, never annotated.

Each entry is a heading, a tag line - **Type:** `bug`, `debt`, `feature` or `docs`, then
**Importance** and **Effort**, each `low`, `medium` or `high` - and one paragraph. No design: if it
needs more, it needs an ADR or a plan note. `docs/spec.md` §3.3 defines the scales.

## Build a worked example

**Type:** docs - **Importance:** medium - **Effort:** high

A small repository with realistic messy documentation, before and after. For a method this dependent
on judgement, one worked migration teaches more than another page of troubleshooting. The README
offers this repository as the example, but it is a documentation kit with almost no product code, no
quirks and no archive, so it shows an outside adopter few of the artefacts they would keep. Its
adopted state, given as `DOC_KIT_EVAL_BASE`, would also let the eval scenarios, the coding ones
above all, run in a realistic repository rather than one holding little but the templates.

## Score reports with a model grader calibrated on saved logs

**Type:** debt - **Importance:** low - **Effort:** medium

`check_decay_plan`, `both_limits`, `check_pointer` and `check_work_quirk` in `tests/doc-kit-eval.sh`
decide whether a session reported something by matching its answer against regular expressions. The
first two have failed both ways - missing a report worded another way, and passing sessions that
only quoted text they had written (research note 0005, Dead ends) - and hold now only after patches
fitted to one wording per scenario. Worth doing once report scenarios go beyond the five these
checks grade, or runs outgrow reading every log. Grade each session's final answer with a model as
the `evaluating-agent-instructions` skill's `references/grading.md` describes, with a rubric per
scenario, in a script run over saved results, so that the stub agents still need no model and old
logs can be rescored. Score the saved logs by hand where research note 0005 has not, tune the grader
on some models' logs and measure its agreement on the others', and use it to pick out the logs to
read. Reading them stays: it is how a fault in the kit itself is found.

## Test whether the stanza's prohibitions work better phrased positively

**Type:** debt - **Importance:** low - **Effort:** medium

The `AGENTS.md` stanza states several rules as prohibitions - "**Never "fix" these.**", "Never cite
what it holds.", "don't mark them done" - and research note 0012 cites a source holding that a
prohibition makes the forbidden behaviour more available. Run an eval pair like research note
0011's, one arm per phrasing, on the scenarios that exercise each rule, and keep whichever phrasing
the models follow more reliably.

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
