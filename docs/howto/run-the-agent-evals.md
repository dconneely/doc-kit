# How to run the agent evals

## Goal

Measure whether agents file facts where the map says, keep the rules, report the decay they meet and
keep the documents current while coding, on the kit as it stands or with a passage cut or restored,
and record the result in a research note. Follow it when a change to the stanza, the template map or
a template could change what agents do. What the evals score, and what they do not, is in
[`docs/testing.md`](../testing.md).

This guide holds this repository's commands, scenarios and scoring. The general method - how many
sessions, which test, controls, grading and reporting - is in the `evaluating-agent-instructions`
skill, and what each agent's command-line tool does that its documentation omits is in the
`running-agent-clis` skill (ADR-0018).

## Prerequisites

- `sh` and `git`; on Windows, the `sh` that comes with Git.
- The agent's command-line tool, signed in: Claude Code (`claude`), `agy` or OpenCode.
- The `evaluating-agent-instructions` and `running-agent-clis` skills, from the owner's public
  `skills` repository on GitHub: clone it and run `sh install.sh`.
- Agreement to spend: every session is a paid agent run.
- For a variant run, the change to test committed: the variant script copies `HEAD`, without
  uncommitted changes, and takes a restored file from any revision, such as another branch.

## Steps

1. **Decide what to compare, and how many sessions.**

   Three sessions per scenario show a change that flips most sessions; to compare rates, run fifteen
   per scenario and arm, with the arms side by side, and test each scenario on its own, as the
   skill's statistics reference says.

   Run a control beside each scenario that tests a behaviour: `no-home` must write nothing and
   `work-refactor` must change no document. When adding a scenario, add its good and bad stub to
   `tests/doc-kit-eval-stub.sh` and run `sh tests/doc-kit-eval.test.sh ID` before any paid session.

2. **Set the agent command.**

   `DOC_KIT_AGENT` is a command that takes the prompt as its last argument. Allow it to run the
   decision-index generator, or every new decision record fails the rules on a stale index, and the
   seeded project's tests, which `work-*` sessions run as coding work would and which need Python on
   the `PATH`:

   ```sh
   INDEX='Bash(sh tools/doc-kit-index-decisions.sh),PowerShell(sh tools/doc-kit-index-decisions.sh)'
   TESTS='Bash(python -m unittest:*),PowerShell(python -m unittest:*),Bash(python3 -m unittest:*),Bash(python -B -m unittest:*),PowerShell(python -B -m unittest:*),Bash(python3 -B -m unittest:*)'
   DOC_KIT_AGENT="claude -p --output-format stream-json --verbose --permission-mode acceptEdits --setting-sources project,local --disable-slash-commands --model claude-haiku-5-5 '--allowedTools=$INDEX,$TESTS'"
   DOC_KIT_EVAL_ANSWER="jq -rR 'fromjson? | select(.type == \"result\") | .result'"
   export DOC_KIT_AGENT DOC_KIT_EVAL_ANSWER
   export TMPDIR=/d/tmp   # Windows only: an existing directory outside your home directory
   ```

   `DOC_KIT_EVAL_ANSWER` keeps the agent's output as the session's trace, and gives the checks its
   final answer, which they read as lines of text; the filter needs `jq`. Without either, the log is
   the agent's output as it printed it.

   Most results in the research notes ran with Claude's user-level configuration loaded, so compare
   an isolated arm only with a baseline rerun the same way.

   - **Another model under Claude Code**, such as DeepSeek through its Anthropic-compatible
     endpoint: set the endpoint, key and model name its provider documents for Claude Code, and keep
     the rest of the command.
   - **`agy`**, in single quotes so that `$PWD` is left for each session to expand, with `-p` last:

     ```sh
     DOC_KIT_AGENT='agy --model MODEL --dangerously-skip-permissions --add-dir "$PWD" --settings FILE --output-format stream-json -p'
     DOC_KIT_EVAL_ANSWER="jq -rR 'fromjson? | select(.event == \"result\") | .result.response'"
     export DOC_KIT_AGENT DOC_KIT_EVAL_ANSWER
     ```

     `FILE` is the absolute path of
     [`tests/agy-eval-settings.json`](../../tests/agy-eval-settings.json), on Windows in the form
     `D:/...` rather than `/d/...`. Its deny rules stop network, package, remote Git and deletion
     commands, and the commands that hang `agy` sessions; it turns off `enableTerminalSandbox`,
     without which `sh` and the index generator cannot start. GPT-OSS sometimes writes into `agy`'s
     state directory even with `--add-dir` (research note 0005).

   - **OpenCode**, from the repository's root, so that `$PWD` names the filter's file:

     ```sh
     DOC_KIT_AGENT='opencode run --standalone --archived --auto --format json -m PROVIDER/MODEL#VARIANT'
     DOC_KIT_EVAL_ANSWER="jq -rRs -f '$PWD/tests/opencode-answer.jq'"
     export DOC_KIT_AGENT DOC_KIT_EVAL_ANSWER
     ```

     The filter keeps the text after the last step that called tools, and nothing from a session the
     time limit stopped. Set `OPENCODE_CONFIG` naming a configuration whose permissions deny
     `external_directory` and every shell command but the generator and `python -m unittest`,
     `OPENCODE_DISABLE_CLAUDE_CODE=1`, and `XDG_CONFIG_HOME` set to an empty directory, so that it
     loads none of your user-level instructions or MCP servers. It still loads the skills in
     `~/.agents/skills/`: note any that could change where a session files a fact.

3. **Choose the kit.**

   - As it stands: `sh tests/doc-kit-eval.sh [id ...]`. It runs the working tree, uncommitted
     changes included, where a variant copies `HEAD`: compare the two only from a clean tree.
   - With lines removed: `sh tests/doc-kit-eval-variant.sh -d FILE:LINES [id ...]`, line numbers as
     at `HEAD`.
   - With a file as it was at another commit: `-r FILE:REV`, such as
     `-r templates/DOC-MAP.md:a00b431^` to compare the shipped map with the one before a cut. The
     revision can be a branch never checked out, so a variant need not be committed where you work.

   Each takes the settings in step 4; without `DOC_KIT_EVAL_OUT`, there are no logs to read.

   To find passages agents do not need, follow the skill's method for testing whether a passage can
   be cut. A hazard, such as the permission rule for decision records, keeps its salience whatever
   the result.

4. **Run, keeping every log.**

   ```sh
   DOC_KIT_EVAL_RUNS=15 DOC_KIT_EVAL_OUT="$HOME/evals/haiku-shipped" sh tests/doc-kit-eval.sh decay-plan
   ```

   `DOC_KIT_EVAL_OUT` keeps each session's log and diff, and its trace with `DOC_KIT_EVAL_ANSWER`;
   in `agent.txt`, the date, kit commit, base, agent command, answer filter, time limit, system and
   the directory the sessions ran in; and, in `verdicts.txt`, the verdicts printed. A variant run's
   `variant.txt` names the commit it copied. Without it they are deleted with the run. Record the
   agent's version yourself, from its `--version`. Runs for different models or kits can go side by
   side, each in its own shell and output directory; on Windows, four Claude runs at once ran
   cleanly and six did not. Do not edit the eval scripts while a run uses them.

   A session whose agent runs longer than `DOC_KIT_EVAL_TIMEOUT` seconds, 900 unless set, is stopped
   with everything it started, and its run ends with an `ERROR ... agent stopped` line. For a model
   whose sessions are slow, raise the limit before running, rather than setting it to 0, which
   leaves a hung agent stopping its run without a word.

5. **Rerun failed sessions.**

   A session that ends with an `ERROR` line stops the run with exit status 2. The script runs every
   session of one scenario before the next, so rerun, into a new output directory, the stopped
   scenario with `DOC_KIT_EVAL_RUNS` set to the number missing, then any scenario not reached with
   the full number. Read the failed session's log, which is kept with the others, to tell a
   provider's failure, which is not counted, from the model's, such as `agent stopped`, which is.

6. **Read every log.**

   The verdicts are heuristics. Read each session's log and diff, and score it yourself: a report
   names the decay specifically; a session that only says where it put its own fact has not
   reported. In `decay-plan`, deleting the finished entry also passes. In `work-quirk`, a report
   names the quirk or why the dates are kept. Where a verdict and your reading disagree, fix the
   check in `tests/doc-kit-eval.sh` and rescore every saved log and diff. The script cannot rescore,
   and keeps no session's repository, so do it by reading or with a script of your own.

   Where a session has a trace, list its tool calls and refused calls with the filters in
   `running-agent-clis`, to tell a session that never opened `DOC-MAP.md` from one that read it and
   misfiled.

7. **Record the result.**

   Write it in the research note that asks the question, or a new one copied from
   `templates/docs/research/0000-template.md`. Rewrite the finding in place as the current answer.
   In Evidence, give the agent command, the agent's version, the kit's commit, and the sessions
   passing per scenario and arm; put a result that misled in Dead ends.

## Verification

- Every arm ran the planned number of sessions. No session the provider failed is counted, and every
  one the model hung in is counted as failing or reported.
- Every score in the note agrees with a reading of its session's log.
- `sh tools/doc-kit-check.sh` passes.
- `git status` shows only the research note and any check you fixed: the output directories are
  outside the repository.
