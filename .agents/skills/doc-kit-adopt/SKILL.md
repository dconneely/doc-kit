---
name: doc-kit-adopt
description: Apply doc-kit's documentation structure to another repository, or resume an adoption already in progress. Use when asked to adopt, install, or apply this kit to a target repository, or to continue one already started.
---

# Applying doc-kit to another repository

Find both repositories before anything else: this kit's path, and the target's. The skill may run
from either. The target is elsewhere, given as a path - `../my-cool-repo/` or similar. Ask for it if
not supplied.

## Before anything else

**Every file you touch belongs to the target repository.** Nothing in doc-kit itself changes during
an adoption - not its map, plan, or changelog. Editing a path outside the target means you're
damaging the kit, not adopting it.

**Read the target's instruction files before any edit.** That means `AGENTS.md`, `CLAUDE.md`,
`.github/copilot-instructions.md`, `.github/instructions/*.instructions.md`, and any similar file,
including nested `AGENTS.md` files. They are binding for the target. doc-kit's own `AGENTS.md`
describes _this_ repository, not the target - it doesn't apply there. If the target's rules conflict
with `ADOPTING.md`, ask the owner; do not choose silently.

Check the target's `git status` first. Anything already uncommitted there isn't yours - note it and
keep it separate from what you touch, so it isn't swept into a summary or a blanket `git add -A`. A
person would notice a dirty working tree unprompted; an agent needs telling.

Keep the adoption's changes apart from any the target's own tooling makes. If its hooks or
formatters change files the adoption did not touch, stop and report those changes rather than
including them.

## The procedure

`ADOPTING.md` is the procedure - read it and follow Steps 0-5 in order, or its "Updating an earlier
adoption". Don't work from memory of it, and don't restate it to the user instead of doing it.
`ADOPTING-NOTES.md` is the background to the procedure and to this skill: why each rule exists, and
the judgement calls for cases that won't settle.

Template content comes from `templates/`, which maps onto the target's root at the same relative
path; Step 3 says what to take and when.

The README's "Driving it with an agent" section has a short entry prompt. If a user gives it to you,
treat it as a pointer to this procedure and `ADOPTING.md`, not as a separate specification.

When the target has instruction files of its own, split the work into two sessions as Step 4 says,
with the worksheet as the handoff. Start the second in the target with read access to the kit (in
Claude Code, `--add-dir <kit>`); if that also grants writing, the rule above holds: nothing in the
kit changes. A session already rooted in the target has its instructions loaded, and may do both
parts, with the same gate.

## The gate

**Step 4a produces an inventory. Present it and stop.** A hard stop, not a checkpoint to mention in
passing: move, split, absorb, archive or delete nothing until the owner has reviewed the
dispositions (Step 4b), except the renames Steps 0 and 3 make room with. An update stops at its
inventory the same way.

## Resuming

Real adoptions span weeks and get interrupted. Before starting, check whether
`<target>/docs/plan/adopt-doc-kit.md` already exists:

- **It exists** - under way. Read it, work the unfinished rows, keep it current. Don't restart from
  Step 0.
- **It doesn't, and you were asked to continue an adoption** - the first session's handoff failed.
  Stop and say so; do not start over.
- **It doesn't, and you were asked to adopt** - a fresh adoption starts at Step 0, unless the target
  already has a `DOC-MAP.md`.

**A target with a `DOC-MAP.md` adopted an earlier release. Do not copy templates over its map, plan
or specification;** follow "Updating an earlier adoption" in `ADOPTING.md`.

The worksheet _is_ the state. Keeping it accurate matters more than speed - the next session has
nothing else to go on.

## Finishing

Delete `docs/plan/adopt-doc-kit.md` from the target once its contents are emptied into their proper
homes - check first that nothing in it is the last surviving record of a decision or a finding. Then
run the checker against the target:

```sh
cd <target> && sh <path-to-doc-kit>/tools/doc-kit-check.sh
```

It resolves the map relative to the working directory, so run it from the target's root.

Tell the user the adoption is complete, and that **further work belongs in the target repository**,
not here. The `AGENTS.md` stanza installed in Step 3 carries the ongoing rules; this skill doesn't,
and is now finished.
