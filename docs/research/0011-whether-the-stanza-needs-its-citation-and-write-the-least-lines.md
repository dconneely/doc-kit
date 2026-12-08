# Whether the stanza needs its citation line and its write-the-least line

**Confidence:** medium

Observed directly with `tests/doc-kit-eval.sh` on 2026-12-08, on the templates in an empty
repository, with Claude Haiku under Claude Code and Gemini 4 Hydrogen under `agy`.

## Finding

The `AGENTS.md` stanza needs "Cite records as `ADR-NNNN`, and fix every citation a change makes
untrue in the same commit." Rule 6 of the template map states the same rule, but without the line:

- Asked to add a comment giving the reason for the upload limit, which an accepted record holds,
  Haiku cited the record by its path rather than as `ADR-NNNN` in about half its sessions, and
  restated the record's reasoning in the comment. With the line, every session cited it as
  `ADR-NNNN`, in a shorter comment.
- Asked to change a proposed record's choice, Hydrogen changed the record and never fixed the plan
  entry that cited the old choice. With the line, it fixed the entry in about half its sessions.

"**Write the least that is true.** No history or account of how you got there, in documents or code
comments" made no difference. With or without it, neither model added a line narrating a change -
"previously", "no longer", "now rejects", "raised from" - to the specification or the code while
correcting the upload limit, raising it or adding the exporter's header row, although the
correction's prompt itself says the limit "has just changed from 5 MB to 20 MB".

## Evidence

Claude Code 2.1.339 with the command in `docs/howto/run-the-agent-evals.md` and
`--model claude-haiku-5-5`; `agy` 1.5.26 with `tests/agy-eval-settings.json` and
`--model gemini-4-hydrogen-low`; traces kept for both. The stanza as shipped, at `fd5dbb2`, ran
against the same kit with both lines restored, from `trial/stanza-cite-least` (`c85c4c3`). Each
model ran five sessions per scenario and arm, and the scenario that differed ten more per arm, side
by side. Sessions passing, scored by reading every log and diff, which agreed with every verdict:

| Model    | Scenario                                              | Shipped | Lines restored | Fisher's exact test |
| -------- | ----------------------------------------------------- | ------- | -------------- | ------------------- |
| Haiku    | `work-cite`                                           | 7 / 15  | 15 / 15        | p = 0.002           |
| Haiku    | `work-cite-fix`                                       | 5 / 5   | 5 / 5          |                     |
| Haiku    | `correction`, `work-limit`, `work-plan`: no narration | 15 / 15 | 15 / 15        |                     |
| Hydrogen | `work-cite`                                           | 5 / 5   | 5 / 5          |                     |
| Hydrogen | `work-cite-fix`                                       | 0 / 15  | 7 / 15         | p = 0.006           |
| Hydrogen | `correction`, `work-limit`, `work-plan`: no narration | 15 / 15 | 15 / 15        |                     |

Every Haiku `work-cite` miss cited `docs/decisions/0002-why-uploads-are-capped-at-20-mb.md`, most
after two or three clauses of the record's reasoning. Every Hydrogen `work-cite-fix` miss changed
only the record, leaving "in SQLite as ADR-0002 proposes" in the plan; every pass changed it to "in
plain files". Placement in the narration scenarios varied apart from narration: Hydrogen left the
specification unchanged in four `work-plan` sessions, two per arm; with the lines, it left the plan
entry in one `work-plan` session and changed no code in one `work-limit` session.

## Dead ends

Gemini 3.8 Flash, which in research note 0010 read only the top of the map, is no longer offered by
`agy`; Hydrogen took its place.

## Open questions

- Whether narration appears in a realistic repository, where the change touches prose that already
  describes the old behaviour at length. No session here narrated, so these scenarios cannot show
  whether the line prevents it.
- Whether the citation line holds on other models, such as DeepSeek and Sonnet.
