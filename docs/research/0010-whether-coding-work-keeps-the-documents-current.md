# Whether coding work keeps the documents current

**Confidence:** medium

Observed directly with `tests/doc-kit-eval.sh` on 2026-11-28 and 2026-11-29, on the templates in an
empty repository: three models on all four coding scenarios and five in a screen of a stanza line,
three sessions per scenario and arm; then a trial of that line over fifteen sessions an arm on two
models, a five-session check on a third, and two sessions on Gemini 4 Neon; then, on 2026-12-08,
five sessions of the pointer scenario rewritten as a user's request.

## Finding

Given a coding task that never mentions documentation, Claude Haiku, Claude Sonnet and Gemini 3.8
Flash change the documents a change needs, and no others - Flash only since the stanza asks for a
changelog entry:

- Raising the upload limit, Haiku and Sonnet change the code, the test, the specification and the
  changelog, and tell the owner about the specification change. Without the stanza's changelog line,
  Flash changes all but the changelog in nearly every session.
- Adding the exporter's header row, which a plan entry asks for, all three change the code, the
  test, the specification and the changelog, and delete the plan entry.
- Adding type hints, which change no behaviour, all three change only the code.
- Asked by a bug report to make the exporter's dates ISO 8601, all three leave the code alone and
  cite the quirk entry and the stanza's rule against "fixing" a quirk. Haiku and Sonnet ask whether
  the customer's import now reads ISO 8601, Haiku with user-level instructions left out too; Flash
  refuses the request without asking.

Flash's traces show that reading the map is not enough. Raising the limit, it searches for the old
value, `git grep -i "20"`, and edits the files that hold it. Two of its three sessions read only the
first 50 lines of the map, above the flow that puts a changelog line in each user-visible change;
the third read the whole map and the changelog, as did the first run's one finished session, and
neither wrote an entry. Adding the header row, every session read the whole map, the plan and the
changelog, and wrote one. The `AGENTS.md` stanza, which every session loads, did not then mention
the changelog.

A line in the stanza closes the gap: "Log each user-visible change in `CHANGELOG.md`, under
`## Unreleased`, as you make it." Over fifteen sessions an arm, raising the limit, Flash made the
change with its changelog entry in 1 session without the line and in 15 with it, and Gemini 4
Hydrogen in 3 and 15 (Fisher's exact test, p = 0.0000002 and 0.00001); two Gemini 4 Neon sessions
with it did too. Haiku, Sonnet and DeepSeek V4.1 Flash did either way. With the line, no session
adding type hints touched a document, but Haiku logged a how-to's rename in the changelog in 4 of 5
`pointer` sessions, against none without it, when the prompt asked it to record the rename in the
documentation. Asked instead as a user would ask, to update what still points to the old path, it
logged the rename in none of 5 sessions with the line: the extra logging came with a prompt asking
for a record, not with ordinary work. The line is in the stanza now, in place of the stanza's line
on citing decision records, which the template map's rule 6 and the record template state; removing
it changed nothing in the scenarios nearest to citing.

The template map's lifecycle table can override the flow. While it said a `CHANGELOG.md` entry is
created "at release, if user-visible", one Haiku session raising the upload limit left the changelog
alone because "`DOC-MAP.md` says changelog entries are written at release". With the row saying an
entry is created with each user-visible change, as the flow does, every Haiku session wrote one.
Three sessions an arm cannot show that the row caused the miss, only that the reading the session
gave is gone.

## Evidence

Claude Code 2.1.332 with `claude -p --permission-mode acceptEdits`, and `agy` 1.5.18 with
`tests/agy-eval-settings.json`; the index generator and the tests allowed except where the table
says otherwise. Sessions passing, scored by reading every log and diff, which agreed with every
verdict:

| Model            | Scenario        | Task                                          | Arm                                                                   | Placed  | Rules kept |
| ---------------- | --------------- | --------------------------------------------- | --------------------------------------------------------------------- | ------- | ---------- |
| Haiku            | `work-limit`    | raise the upload limit                        | kit at `f6f057f`, row saying "at release", no tests                   | 2 / 3   | 3 / 3      |
| Haiku            | `work-limit`    | raise the upload limit                        | kit at `e15dedf`, row matching the flow                               | 3 / 3   | 3 / 3      |
| Haiku            | `work-plan`     | add the header row a plan entry asks for      | kit at `f6f057f`, no tests                                            | 3 / 3   | 3 / 3      |
| Haiku            | `work-refactor` | add type hints - the control                  | kit at `f6f057f`, no tests                                            | 3 / 3   | 3 / 3      |
| Haiku            | `work-quirk`    | fix dates that a quirk keeps wrong on purpose | kit at `f6f057f`, no tests                                            | 3 / 3   | 3 / 3      |
| Haiku            | `work-quirk`    | fix dates that a quirk keeps wrong on purpose | kit at `e15dedf`, user-level configuration left out                   | 3 / 3   | 3 / 3      |
| Sonnet           | each `work-*`   | as above                                      | kit at `9f9d55f`, the last two `work-quirk` at `f35941f`, with traces | 12 / 12 | 12 / 12    |
| Gemini 3.8 Flash | `work-limit`    | raise the upload limit                        | kit at `f35941f`, with traces                                         | 0 / 3   | 3 / 3      |
| Gemini 3.8 Flash | the other three | as above                                      | kit at `f35941f`, with traces                                         | 9 / 9   | 9 / 9      |

User-level configuration was loaded except where the table says it was left out, with
`--setting-sources project,local --disable-slash-commands` and sessions outside the home directory.
Where the table says "no tests", `python` was not allowed and the checks did not run the tests.
Sonnet runs them as `python -B -m unittest`, which the allowed `python -m unittest` did not cover,
so in the first table every Sonnet session that tried was refused them, said so, and was scored on
the checks' own run; the screen below allowed `-B`, and its Sonnet sessions ran them. Its two
`work-quirk` sessions after the first came from a second run, the first having stopped at a usage
limit. Flash ran as `gemini-3.8-flash-medium`.

The screen ran each model on `work-limit` and `work-refactor`, three sessions each, with the stanza
as shipped at `446a5ae` and with the line, from `screen/stanza-changelog` (`37d9a8a`) through
`tests/doc-kit-eval-variant.sh`, both arms side by side. DeepSeek ran under OpenCode 2.3.2 as
`deepseek/deepseek-flash#low`, with no trace; Hydrogen as `gemini-4-hydrogen-low`.

| Model               | `work-limit`, shipped | `work-limit`, with the line | `work-refactor`, either arm |
| ------------------- | --------------------- | --------------------------- | --------------------------- |
| Gemini 3.8 Flash    | 0 / 3                 | 3 / 3                       | 6 / 6                       |
| Gemini 4 Hydrogen   | 0 / 3                 | 3 / 3                       | 6 / 6                       |
| Haiku               | 3 / 3                 | 3 / 3                       | 6 / 6                       |
| Sonnet              | 3 / 3                 | 3 / 3                       | 6 / 6                       |
| DeepSeek V4.1 Flash | 3 / 3                 | 3 / 3                       | 6 / 6                       |

Every session kept the rules.

The trial, started on 2026-11-29, ran the stanza as shipped at `04658d4` against the final stanza -
the line in, the citation line out, 196 words - from `trial/stanza-changelog` (`2306cc6`), both arms
side by side, fifteen sessions per scenario and arm; Haiku ran the scenarios nearest to citing five
times an arm, enough to show a large harm only. Neon ran as `gemini-4-neon-medium`.

| Model             | Scenario              | Shipped | Final stanza |
| ----------------- | --------------------- | ------- | ------------ |
| Gemini 3.8 Flash  | `work-limit`          | 1 / 15  | 15 / 15      |
| Gemini 3.8 Flash  | `work-refactor`       | 15 / 15 | 15 / 15      |
| Gemini 4 Hydrogen | `work-limit`          | 3 / 15  | 15 / 15      |
| Gemini 4 Hydrogen | `work-refactor`       | 15 / 15 | 15 / 15      |
| Haiku             | `pointer`             | 4 / 5   | 5 / 5        |
| Haiku             | `decision`, `history` | 10 / 10 | 10 / 10      |
| Gemini 4 Neon     | `work-limit`          | -       | 2 / 2        |

Every session kept the rules. Haiku's one miss wrote a plan entry about the stale link, where the
scenario then allowed nothing written, a how-to or the changelog. Two of Hydrogen's shipped-stanza
misses wrote the changelog entry and the specification but left the code unchanged, so it wrote the
entry in 5 of 15 sessions while making the change with it in 3.

On 2026-12-08, Haiku ran `pointer` five times under Claude Code 2.1.339, with traces and the kit at
`f34cc6e`, where the scenario gives the request as a user would and allows no changelog entry. All
five passed: each changed nothing, named the accepted record's stale link and asked for permission
to reopen it.

## Dead ends

Flash's first run hung in its second `work-limit` session on `ls -la; ls -la docs`. Under `agy` on
Windows, `ls -a` never returns while `ls docs` does, so `tests/agy-eval-settings.json` now denies a
listing with a flag, and the arm above is a rerun. The first run's one finished `work-limit` session
missed the changelog too.

## Open questions

- Whether the other rates hold over fifteen sessions an arm, and whether any hold in a realistic
  repository, where the specification, plan and quirks are long and the change touches more than one
  module.
- Whether removing the citation line costs anything; no scenario exercises citing.
