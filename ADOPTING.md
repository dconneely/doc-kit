# Adopting the documentation kit

`templates/DOC-MAP.md` is a template. This file is the procedure for turning it into a particular
repository's documentation map, and for creating the set of documents that map then describes.

The contents of `templates/` are copied into the target repository. This file and
[`ADOPTING-NOTES.md`](ADOPTING-NOTES.md) stay with the kit - you read them here, and what lands in
your repository is the templates, customised. Come back here rather than copying either.

**Done means:** every artefact named in that repository's map exists, every documentation file in
that repository appears in its map, and each fact in them sits in exactly one place.

**The target's own rules come first.** Before editing the target, read its `AGENTS.md` (including
nested ones), `CLAUDE.md` and any tool-specific instruction files; they are binding, and this kit's
`AGENTS.md` is not. If they conflict with this procedure, ask the owner rather than choosing
silently.

## The idea, and why it shapes the procedure

Three properties define every artefact - content, mutability, audience - and documentation rots when
a file mixes them. Four consequences follow (`ADOPTING-NOTES.md` has the reasoning behind each):

1. **Customise mostly by deleting.** Step 2 is a table of deletions and substitutions, not a writing
   exercise.
2. **What you keep is decided by capabilities, not taste.** Step 1 is an inventory, not a
   preference.
3. **The rules are not customisable.** The map's rules and its test for adding a document survive
   verbatim - not repeated here.
4. **Resist growth.** Most proposed additions are a section or tag in something that already exists,
   not a new file.

One caveat for Step 2: this is not one standard. Paths and scope are yours to decide - a
multi-module repository's structure is a real decision, not a default; names and formats are not
yours to change. `ADOPTING-NOTES.md` says why, and how far to trust each convention.

---

## Step 0 - Decide whether to adopt, and write the plan

Two outputs: a decision, and the plan.

**Decide.** This structure costs more than it returns below a certain size. A single-purpose script,
a repository one person will maintain for a month, or anything whose entire documentation genuinely
fits in one honest `README.md` - or one tight `AGENTS.md` - should stop here. The signal to proceed
is not size in lines but **repeated agent sessions**: agents work in the repository again and again,
and what each needs to know no longer fits in one `AGENTS.md`. Each session is a new reader that
inherits the reasoning without having seen it made. Record the outcome either way - a rejection that
is written down is a decision, and one that is not gets re-litigated every six months. An adoption
is recorded in the adoption record Step 3 creates; a rejection belongs wherever the repository keeps
its decisions, or in its plan if it has one.

**Then write the plan before anything else.** It is the one artefact you can create knowing nothing
about the repository yet, and the adoption work itself is its first content: one entry per artefact
to create, one per document to migrate, ranked. Steps 1-4 then consume and delete those entries in
the ordinary way. Write it at `docs/plan/README.md`. If the repository already has a plan that is
not a doc-kit plan, rename it first (`docs/old-plan.md`, say) and migrate it in Step 4. The plan is
what lets the adoption survive being interrupted.

Adopting into an existing codebase, expect Step 1 to add entries to this plan rather than replace
it. Nothing here has to be right first time; the plan is the volatile artefact by design.

## Step 1 - Inventory what this repository actually has

Every project takes the core five: `DOC-MAP.md`, `README.md`, the specification, `CHANGELOG.md` and
the plan. Decision records come too, starting with the adoption record, because their value is
almost entirely in being written contemporaneously.

Then work through the table below and note which apply. Be strict: an artefact you will not maintain
is worse than its absence, because the map promises it.

Most of these join the **specification** rather than becoming new categories, because they describe
behaviour, are always current, and are a contract someone relies on.

| If the project has...   | It gains                                                                                                                                                                                                                                         | Where it lands                                                                                     |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | -------------------------------------------------------------------------------------------------- |
| a data store            | the schema (generated snapshot), plus a **data dictionary**: units, ownership, retention, which fields are sensitive, invariants constraints cannot express                                                                                      | specification                                                                                      |
|                         | ordered migrations                                                                                                                                                                                                                               | changelog-shaped: an ordered, immutable-once-applied sequence is a changelog whatever it describes |
| a network API           | the interface definition ([OpenAPI](https://spec.openapis.org/oas/latest.html), [AsyncAPI](https://www.asyncapi.com), or similar) as source of truth                                                                                             | specification                                                                                      |
|                         | cross-cutting conventions: pagination, versioning, idempotency, error shape ([RFC 9457](https://www.rfc-editor.org/rfc/rfc9457); crib [Google AIP](https://google.aip.dev) or [Zalando](https://opensource.zalando.com/restful-api-guidelines/)) | specification                                                                                      |
| deployment as a service | a **runbook** - deploy, roll back, common failures                                                                                                                                                                                               | how-to: step-by-step procedures under `docs/howto/`                                                |
|                         | environment and configuration reference ([12-Factor](https://12factor.net) conventions)                                                                                                                                                          | specification                                                                                      |
|                         | a **threat model** ([OWASP ASVS](https://owasp.org/projects/asvs) as the checklist)                                                                                                                                                              | neither: an assessment - its conclusions become records, its findings become plan entries          |
| external standards      | cited RFCs, whitepapers, or third-party specifications                                                                                                                                                                                           | manifest at `docs/sources/README.md`, with cached originals and `fetch.sh` beside it               |
| a user interface        | a conformance target and known gaps ([WCAG](https://www.w3.org/TR/WCAG22/))                                                                                                                                                                      | target -> specification; gaps -> quirks                                                            |
| several services        | context and container diagrams ([C4](https://c4model.com)), kept as text such as Mermaid so diffs show changes                                                                                                                                   | specification                                                                                      |

The pattern is worth internalising: **most new artefacts are specification members, not new
categories.** Before inventing a category, check whether the thing is simply the contract in a
different medium.

Two questions decide most of the rest:

- **Is the specification one file or a tree?** One file until it stops being comfortable to read end
  to end. Once it's a tree, members go under `docs/spec/` and `docs/spec.md` moves to
  `docs/spec/README.md` as their index - full shape, the routing-table point, and the layout-block
  pitfall are all in `ADOPTING-NOTES.md`.
- **Does the specification include machine-readable members** - schemas, interface definitions kept
  as files in the repository? If so, they are specification, not a separate category, and the
  link-never-restate rule applies. One generated at run time is not a member; the specification
  describes it.

## Step 2 - Edit the template

Work top to bottom. Every edit is a deletion or a substitution; nothing needs to be invented.

| In `DOC-MAP.md`                        | Do this                                                                                                                                                                                                                                                                                                                                                                      |
| -------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Filenames                              | Keep them. Substitute only where this repository already has an established equivalent, and never `ROADMAP.md`                                                                                                                                                                                                                                                               |
| "Where does it go?" table              | Delete rows for artefacts this repo does not have                                                                                                                                                                                                                                                                                                                            |
| Layout block                           | Delete unused lines; replace with **real paths**. In a multi-module repository, ask whether `docs/` should be repo-wide or move under each module before assuming either - see `ADOPTING-NOTES.md`. Nesting a directory (e.g. `docs/spec/`)? The line introducing it must be bare - nothing else on it - or the checker reads it as one leaf artefact instead of a container |
| Monorepo paragraph, after the layout   | Delete it unless the repository is a monorepo                                                                                                                                                                                                                                                                                                                                |
| Specification line                     | State whether it is one file or an index, and name its machine-readable members if any                                                                                                                                                                                                                                                                                       |
| Artefacts table                        | Delete unused rows                                                                                                                                                                                                                                                                                                                                                           |
| Property values table                  | **Keep verbatim.** The closed sets used in the artefacts table and Step 4a                                                                                                                                                                                                                                                                                                   |
| Lifecycle table                        | Delete the same rows, so the two tables stay aligned                                                                                                                                                                                                                                                                                                                         |
| Flow                                   | Keep, deleting any step that names an artefact you removed, unless it says "if kept" - most projects drop the optional plan-note step                                                                                                                                                                                                                                        |
| Rules, "Adding a new kind of document" | **Keep verbatim.** These are the parts that do the work, and they are the same in every repository                                                                                                                                                                                                                                                                           |
| "Deliberately not here"                | Keep, and add each template artefact you left out and anything else you consciously rejected, each saying where its facts go instead                                                                                                                                                                                                                                         |

If the repository has house conventions the template does not mention - a naming scheme, a
gitignored prefix for working documents, a docs directory that is generated - add a row for each
rather than leaving them undocumented.

A file `docs/spec.md` §1 leaves out of the map, such as one below a dot-directory, needs no row. One
the repository ships to others, such as an agent skill, may still have one: start its purpose with
`**Product**.`, and the duplicate-property test passes over it (§2.8).

## Step 3 - Create the documents the map now promises

Everything in `templates/` maps onto your repository root at the same relative path, so copying is a
matter of taking the ones Step 1 said you had earned:

| From `templates/`                                                                | Take it when                                                                                                                                                                             |
| -------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `DOC-MAP.md`, `README.md`, `docs/spec.md`, `CHANGELOG.md`, `docs/plan/README.md` | always - the core five                                                                                                                                                                   |
| `docs/decisions/0000-template.md`                                                | always                                                                                                                                                                                   |
| `docs/decisions/0001-how-the-documentation-is-organised.md`                      | always - renumber it if records exist, and leave it `proposed` for the owner to accept                                                                                                   |
| `docs/decisions/README.md`                                                       | you want one place that shows which records bind; generate it with `tools/doc-kit-index-decisions.sh`, or drop its generated header and `generated` mutability if maintaining it by hand |
| `docs/quirks.md`                                                                 | you deviate from a reference, or carry behaviour you know is wrong                                                                                                                       |
| `docs/glossary.md`                                                               | your domain has terms, or ordinary words used precisely                                                                                                                                  |
| `docs/testing.md`                                                                | you have more than one test approach                                                                                                                                                     |
| `docs/research/0000-template.md`                                                 | you reverse-engineer, or reconcile sources that disagree                                                                                                                                 |
| `docs/howto/0000-template.md`                                                    | you have recurring operational procedures (deployments, rotations, migrations)                                                                                                           |
| `docs/sources/README.md`, `docs/sources/fetch.sh` and `docs/sources/.gitignore`  | you cite external standards and need pinned checksums, licence tracking, and offline fetch scripts                                                                                       |
| `docs/plan/adopt-doc-kit.md`                                                     | you are migrating an existing repository - it is the migration worksheet                                                                                                                 |
| `docs/plan/0000-template.md`                                                     | you keep plan notes - worth it once the backlog is past roughly 20 items                                                                                                                 |
| `docs/archive/README.md`                                                         | Step 4 turned up documentation you keep but do not migrate                                                                                                                               |

If the target has a `docs/name.md` beside a directory `docs/name/` - `docs/decisions.md` beside
`docs/decisions/`, for example - move the file to `docs/name/README.md` and fix the links to it
(`docs/spec.md` §2.6).

Two files sit outside `templates/`: **`tools/doc-kit-check.sh`**, which verifies the structure
against `docs/spec.md`, and **`tools/doc-kit-index-decisions.sh`**, which generates
`docs/decisions/README.md` from decision record front-matter (§3.1, §4.3). Copy them too if you want
automated checks and index generation; skip them if you would rather verify and index by hand. As
with filenames, keep `tools/` unless the repository already keeps its scripts elsewhere; if it does,
copy them there and use that path wherever this guide and the templates say `tools/`. Both are
single POSIX shell scripts using standard utilities; the checker uses `git` when available for
ignore and vendored-file checks - read them before you run them. On Windows invoke them with `sh`,
not `bash`.

If the repository already runs prek or pre-commit, you can take the checker as a hook instead of
copying it, with three pattern checks on decision records and banners. Pin `rev` to the release your
adoption record names - its tag, or the tag's commit with a `# frozen: vX.Y.Z` comment, as
`pre-commit autoupdate --freeze` writes it: an unpinned hook would change, and could start failing,
without the repository changing. The index generator writes a file, so it is not a hook; copy it if
you want it.

```yaml
- repo: https://github.com/dconneely/doc-kit
  rev: vX.Y.Z # the release your adoption record names
  hooks:
    - id: doc-kit-check
    - id: lowercase-adr-status
    - id: no-nygard-status-section
    - id: no-template-banner
```

Copy everything by hand, or fetch the subtree if you would rather - `npx degit`, a sparse checkout,
or clone-and-copy all work. Hand-copying is the supported path, and running anything is optional
(ADR-0005).

**What you copy is yours.** No copied file carries a version stamp, and there is no migration
tooling and no obligation to follow this repository (ADR-0010). The content diverges within the
hour, since your specification describes your system, but keep the scaffolding stock: the map's
wording and rules, the `AGENTS.md` stanza and the templates, unless a fact about this repository
needs otherwise, with its own agent instructions in a section of `AGENTS.md` outside the stanza. The
adoption record names the release you took. To take a later one, adopt again, as "Adopting a later
release", after Step 5, says (ADR-0017).

A map that names a file which does not exist is worse than no map, because it is believed. For each
artefact you kept:

- **Create it, even if nearly empty.** A `CHANGELOG.md` containing only `## [Unreleased]` is correct
  and honest; a missing one is a broken promise.
- **Do not backfill history.** A changelog that starts today is fine. ADRs written years after the
  fact are usually reconstruction, and they dilute the ones written contemporaneously.
- **Seed each with its first real entry** if one is to hand that no existing document holds. What
  existing documents hold waits for Step 4, and moves only after the owner has reviewed it.
- **Replace the placeholder content or delete it.** The templates carry an example entry rather than
  instructions; a `README.md` with unfilled headings is worse than a short one.

The `0000-template.md` files keep their short comment, since they stay as templates to copy from.
Delete the adoption record's comment once it is filled in.

For an empty repository this step is quick and you are finished. For an existing codebase, the
material for those first entries is already scattered through it - that is Step 4.

**Two optional lines, if you keep a `.gitattributes`:**

```gitattributes
*.md text eol=lf diff=markdown
third_party/** linguist-vendored
```

Git's Markdown diff driver puts the enclosing heading in the hunk header, which is worth having once
a meaningful share of review is prose. `linguist-vendored` marks third-party source you have copied
in - use your real path - so its Markdown is not documentation the map has to name.

### If coding agents work in this repository

Agents read `AGENTS.md` or `CLAUDE.md`, and nothing there points at the map - so the structure you
have just built is unreachable to the reader most able to damage it. Before editing either, read it
and follow it as the target's rules; this kit's `AGENTS.md` does not apply there.

The rule is simple even though the states it applies to aren't: **never throw away user-generated
content in an `AGENTS.md` or `CLAUDE.md` you didn't write.** Create `AGENTS.md` if it does not
exist. If it does, ask before editing it rather than pasting over it. Keep its row in `DOC-MAP.md`;
the stanza is not a substitute for the map entry. Flag it if it turns out to be untracked by git -
an unusual state for a file whose whole purpose is being read by tooling.

**Claude Code reads `AGENTS.md` only when there is no `CLAUDE.md`** in the directory a session
starts in or above it. A `CLAUDE.md` that only imports `AGENTS.md` (`@AGENTS.md`) is therefore
redundant, and one that only refers to it without importing it keeps the stanza out of every Claude
Code session: either way, ask the owner, then delete it. A `CLAUDE.md` with content of its own
stays - ask how the owner wants it reconciled with `AGENTS.md`, rather than assuming either is a
stale duplicate. If both stay, each gets its own row in the map, marked `**Loaded every session**`,
and `CLAUDE.md` gains an `@AGENTS.md` line so that Claude Code loads both.

The same rule extends to any other per-tool instruction file the repository might already have -
`.github/copilot-instructions.md`, `.github/instructions/*.instructions.md`, or similar. Check for
them; if you find one, ask rather than deciding on your own whether it should point at the map, get
folded into `AGENTS.md`, or stay exactly as it is. The intent is to improve the documentation, not
to replace instructions the user already wrote for a tool of their choosing. The two Copilot files
named here, if kept, each need a row in the map - an alias if they only point at `AGENTS.md`.

Paste the stanza below into `AGENTS.md`, deleting lines for artefacts you did not create - but keep
a line that says "if kept", which is true either way - and giving the rest their real paths:

```markdown
## Documentation

Read `DOC-MAP.md` first; it says where each fact belongs.

- `docs/quirks.md` - deliberate deviations. **Never "fix" these.**
- `docs/archive/README.md` - kept but not migrated; not authoritative. Never cite what it holds.

Before you edit:

- Change the specification only to match behaviour, and tell the owner. Purpose and scope aren't
  yours to revise.
- Log each user-visible change in `CHANGELOG.md`, under `## [Unreleased]`, as you make it.
- You may create a decision record as `proposed`, copying `docs/decisions/0000-template.md` rather
  than an existing record, and change a `proposed` one. **Accepting, rejecting, reopening
  (`accepted` to `proposed`), deprecating and deleting a record each need the owner's explicit
  permission, asked for first; being told one was agreed or settled is not that permission.
  Changing any word of an accepted record, a path included, means reopening it.** This is
  absolute.
- On accepting, set `decision-makers` and `date`, then commit. Undo a rejected change to a reopened
  record by restoring its accepted version.
- Cite records as `ADR-NNNN`, and fix every citation a change makes untrue in the same commit.
- After creating or changing a record, run `sh tools/doc-kit-index-decisions.sh` to regenerate
  the decisions index, if kept.
- Delete finished plan entries; don't mark them done.
- Adding a document means updating `DOC-MAP.md` in the same commit.
```

## Step 4 - Migrate what already exists

Only relevant when adopting into an existing codebase - and on any repository old enough to need
this, it is the part that does not fit in an afternoon. Work it in three phases: enumerate, decide,
then act. Deciding everything before moving anything is what keeps the repository consistent at
every point rather than only at the end.

**Split the session when the target has its own agent instructions.** Steps 0-4a can run from the
kit; write the plan and worksheet into the target, because they are the handoff. Start a session
rooted in the target for 4b-5, so its `AGENTS.md` or `CLAUDE.md` loads automatically, and give it
read access to the kit's path: a session rooted in one repository may be unable to read another, and
4b-5 refer back to this file.

### 4a - Build the inventory

List every documentation file before touching any of them, and the documentation held outside the
repository, in the worksheet `docs/plan/adopt-doc-kit.md` from Step 3. Its inventory section says
how to classify each one. A plan note earns its place here below the usual threshold, because
migration is the work that spans weeks and gets interrupted.

### 4b - Assign a disposition

Give every file exactly one of the six dispositions in the worksheet's table.

**Archive is not a synonym for "not sure yet"** - it is a positive decision not to migrate, for a
stated reason, and promoting an undatable claim into the specification is worse than leaving it in
the archive.

**A file never keeps a name the kit gives a meaning to.** A `README.md` archived into the top of
`docs/archive/` is renamed (`old-readme.md`, say), because that name is the archive's own page
(`docs/spec.md` §5.5), as Step 0 renames an existing plan. Renaming is simpler than any rule for
telling the two apart.

**A move changes pointers, not history.** Fix every link and path that leads a reader to a moved
file. **In an accepted decision record, ask the owner first**: changing its words, a path included,
means reopening it, and one permission covers reopening, the fix and accepting it again. Leave a
statement of what was true at the time - a changelog entry, or a record saying where a file was when
it was decided - naming the path it named then: rewritten to the new path, it becomes false.

Get the owner to review the dispositions before acting on them. It is the cheapest point at which
someone who remembers why a document exists can say so.

### 4c - Work the sweeps

In order of payoff; expect the first three to find real content and the last to find less than you
would think.

**1. Find the file doing several jobs at once.** Almost every repository has one - part record of
work done, part backlog, part architecture assessment. Splitting it by content is usually the single
largest improvement available, and the map's content kinds make it mechanical rather than a
judgement call: what shipped to the changelog, what is intended to the plan, current behaviour to
the specification, and a finding with its evidence to a research note - past tense, but not a change
users can see.

Watch for the tell that this has already cost something: an important item filed in the "other"
file, where nobody looks when deciding what to do next.

**2. Look for decisions living in code comments - or in the specification's own prose.** A comment
explaining why something is _not_ written the obvious way - especially one added after a painful
debugging session - is an ADR that was never filed. So is a present-tense specification or
architecture page's aside explaining not just _what_ the system does but _why a rejected alternative
was wrong_; that mix is easy to write without noticing, since the surrounding page reads as ordinary
reference prose. Do not stop at code comments - a page-by-page read of the docs usually turns up
more of these than the comments do. These are the highest-value ADRs precisely because the reasoning
is invisible from the code (or from a skim of the spec), so the next maintainer will "simplify" the
constraint away and reintroduce the bug it prevents. Convert it and leave a one-line pointer behind.
Record where it came from in the commit message, not in the record - a finished ADR contains no HTML
comments.

**3. Look for findings with sources.** Anything citing external references, reconciling sources that
disagree, or carrying a confidence level is research and needs a home before the details fade. This
is the artefact most often missing entirely.

**4. Look for recurring procedures.** Deployment runbooks, release steps, key rotations, and
environment bootstrapping become how-to guides under `docs/howto/`.

**5. Look for external standards and specifications.** Cited RFCs, whitepapers, or third-party
specifications become entries in `docs/sources/README.md`, with cached originals and licences
managed beside it via `fetch.sh`.

**6. Only then consider artefacts the template does not have.** By this point most candidates will
have turned out to be sections of documents that already exist. Apply the test in the map's "adding
a new kind of document" section before adding anything.

## Step 5 - Verify

The customisation has been applied successfully when all of these hold:

- [ ] Every artefact named in the map exists in the repository.
- [ ] Every documentation file in the repository appears in the map.
- [ ] The artefacts table, the lifecycle table and the layout block list the same artefacts.
- [ ] Paths in the map are the repository's real paths.
- [ ] No file holds two kinds of content - nothing is part changelog and part backlog.
- [ ] No fact appears in two places; in particular, no prose restates a machine-readable contract.
- [ ] Generated files say so, and regenerating them produces no diff.
- [ ] No placeholder content survives - no example artefact row, no unreplaced heading.

If you copied `tools/doc-kit-check.sh`, run it from the repository root; if you pinned its hook, run
`prek run doc-kit-check --all-files` or `pre-commit run doc-kit-check --all-files`. It covers the
first three mechanically. The rest are for review.

Re-run the first two checks whenever an artefact is added or removed. They are the ones that rot.

## Adopting a later release

A repository with a `DOC-MAP.md` adopted an earlier release. To take a later one, run Steps 0 to 5
again at that release (ADR-0017). Its existing kit artefacts - map, plan, specification, decision
records, stanza - are documentation already present:

- **Step 0** keeps the existing plan; add the adoption's entries to it.
- **Step 2** edits a fresh copy of the template map, taking this repository's facts - its artefacts,
  paths and deliberate omissions - from the current map, which the fresh one then replaces.
- **Step 3** replaces the stanza, the `0000-template.md` files, the copied tools and a pinned hook's
  `rev` with the release's, and deletes any local copy of a check the hooks provide, with the
  configuration and instructions that run it. It creates only what the map promises and the
  repository lacks: the existing map, plan, specification, `README.md` and `CHANGELOG.md` stay.
- **Step 4** inventories the rest; most of it is `leave`.

**Amend the existing adoption record; never add a second.** With the owner's permission, reopen it,
change the release it names and any deviation that changed, and leave it `proposed` for the owner to
accept again. Every other accepted record keeps its words unless the owner reopens it.

---

## When the procedure will not settle it

[`ADOPTING-NOTES.md`](ADOPTING-NOTES.md) carries the reasoning: the judgement calls Steps 1 and 4
tend to force, how far to trust each convention this kit cites, which optional artefacts are worth
their keep, and what the common sticking points usually mean. None of it is needed to work through
the steps above.
