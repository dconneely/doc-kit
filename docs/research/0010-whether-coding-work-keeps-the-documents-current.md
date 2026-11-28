# Whether coding work keeps the documents current

**Confidence:** low

Observed directly with `tests/doc-kit-eval.sh` on 2026-11-28: three models on all four coding
scenarios and five in a screen of a stanza line, three sessions per scenario and arm, on the
templates in an empty repository. A sample, not a rate.

## Finding

Given a coding task that never mentions documentation, Claude Haiku and Claude Sonnet keep the
documents current as reliably as when they are asked to file a fact, and Gemini 3.8 Flash does
except for the changelog. Each changes the documents a change needs, and no others:

- Raising the upload limit, Haiku and Sonnet change the code, the test, the specification and the
  changelog, and tell the owner about the specification change. Flash changes all but the changelog,
  in every session.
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
changelog, and wrote one. The `AGENTS.md` stanza, which every session loads, does not mention the
changelog.

A line in the stanza closes the gap in a screen of three sessions an arm: "Log each user-visible
change in `CHANGELOG.md`, under `## Unreleased`, as you make it." Raising the limit, Flash and
Gemini 4 Hydrogen wrote the entry in no session without it and in every session with it, and said
they logged the change "under `## Unreleased`"; without it, none of their answers mentions the
changelog. Haiku, Sonnet and DeepSeek V4.1 Flash wrote it either way. With the line, no session
adding type hints touched a document. The line takes the stanza to 213 words, over its budget of
200, so it is not yet in the kit.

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

## Dead ends

Flash's first run hung in its second `work-limit` session on `ls -la; ls -la docs`. Under `agy` on
Windows, `ls -a` never returns while `ls docs` does, so `tests/agy-eval-settings.json` now denies a
listing with a flag, and the arm above is a rerun. The first run's one finished `work-limit` session
missed the changelog too.

## Open questions

- Whether the line's effect holds over fifteen sessions an arm, and what the words cut to fit it
  into the stanza's budget cost.
- Whether the rates hold over fifteen sessions an arm, and in a realistic repository, where the
  specification, plan and quirks are long and the change touches more than one module.
