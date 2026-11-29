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

## Make the pointer scenario detect over-logging

**Type:** debt - **Importance:** low - **Effort:** low

With the stanza's changelog line, Haiku logged the rename of a how-to in `CHANGELOG.md` in 4 of 5
`pointer` sessions, against none without it (research note 0010). The scenario cannot say whether
that is wrong: it allows a changelog entry, and it gives the generic filing prompt, which asks the
agent to record a fact and include a token somewhere. Give it a prompt of its own, as the `work-*`
scenarios have, and allow no changelog entry for a change only contributors see, so that it shows
whether the line makes agents log what users cannot see.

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

## Rewrite research note 0003 as its current answer

**Type:** docs - **Importance:** low - **Effort:** medium

`docs/research/0003-where-agents-file-facts.md` has grown into a sequence of dated runs, with
passages such as "before the correction seed was fixed" and a long account of one agent's sandbox -
the research-diary shape `ADOPTING-NOTES.md` names as a failure. Restate the evidence by model and
repository, keep the results and the dead ends that would save someone repeating the work, and drop
the order in which the runs happened.

## Evaluate the adoption procedure

**Type:** docs - **Importance:** low - **Effort:** high

`tests/doc-kit-eval.sh` measures an agent working in an adopted repository, so it never reads
`ADOPTING.md`, the specification or the `doc-kit-adopt` skill, and cannot show whether text in them
is needed. Scenarios that run an adoption - of an empty repository, of one with messy documentation,
and a re-adoption - would. Each is a long session, so they cost far more than the filing scenarios;
the worked example's starting repository could serve as one.
