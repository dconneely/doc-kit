# Changelog

All notable changes to this project are documented here, following
[Keep a Changelog](https://keepachangelog.com) and [Semantic Versioning](https://semver.org).
Entries describe effects an adopter can see, not internal refactors or plan edits.

## [Unreleased]

## [0.17.0] - 2026-12-13

### Added

- The content value `instruction`, for text that tells its reader what to do, such as agent
  instructions a repository installs or a `CODE_OF_CONDUCT.md` (ADR-0020).
- A map row whose purpose starts `**Loaded every session**.` - a file a tool loads into every
  session, such as `AGENTS.md` - is exempt from the duplicate-property test (ADR-0020). The template
  map's `AGENTS.md` row carries the mark; an adopted map takes it by adopting this release.

### Changed

- The `AGENTS.md` stanza asks again to cite decision records as `ADR-NNNN` and to fix every citation
  a change makes untrue in the same commit. Without the line, agents cited records by path and left
  citations of a changed record's old choice (research note 0011). A repository takes it by adopting
  this release.
- The template map's test for adding a document asks first whether the fact will be read more than
  once and cannot be found by looking at the code, configuration or layout (ADR-0021), and says to
  leave a shared-triple warning between two files holding different facts of one kind (ADR-0020).
- An audience qualifier such as `(agents)` records who a file is written for, not who may read it
  (ADR-0021).
- `ADOPTING.md` Step 2 says to delete the template map's monorepo paragraph unless the repository is
  a monorepo. The procedure's reasoning moves to `ADOPTING-NOTES.md`, and the disposition table is
  kept only in the migration worksheet.

### Removed

- The `immutable` mutability, which no artefact used: every document stays correctable, and Git's
  history keeps what it said (ADR-0019). `doc-kit-check` fails a map row that still uses it.

### Fixed

- The `doc-kit-check` hook runs under pre-commit on Windows, where it stopped with "Executable
  `/bin/sh` not found": `tools/doc-kit-check.sh` now starts `#!/usr/bin/env sh`. The hook takes the
  fix when its `rev` moves to this release, at the next adoption.

## [0.16.0] - 2026-12-02

### Changed

- A re-adoption amends the repository's one adoption record - its release and any deviation that
  changed - instead of writing a new record and deprecating the old one (ADR-0017), so re-adopting
  adds no record. A repository that re-adopted at 0.15.0 can fold its two adoption records back into
  the first, with its owner's permission.

## [0.15.0] - 2026-12-02

### Changed

- A repository takes a later release by adopting again, not by updating (ADR-0017). `ADOPTING.md`'s
  "Updating an earlier adoption" becomes "Adopting a later release": Steps 0 to 5 run again, with
  the existing kit artefacts as documentation already present, and a new adoption record that
  follows the earlier one, which is deprecated but never rewritten. The skill and the worksheet
  template lose their update instructions.
- The changelog template, the `AGENTS.md` stanza and `ADOPTING.md` write the heading for unreleased
  changes `## [Unreleased]`, as Keep a Changelog does, in place of `## Unreleased`. An existing
  changelog can rename its heading at the next adoption.

### Removed

- The checker's special failure for a map with the `Tense` column that 0.13.0 replaced. Such a map
  now fails on each row's content value instead.

### Fixed

- The checker no longer reports a reference label as a citation when the link's text wraps onto it
  from the line before, as in `[inherited` then `attributes][adr7]`.
- The decisions index shows a Confirmation as its record writes it. It used to strip the backticks
  and set the whole paragraph as code, so a Confirmation starting with a code span, or mixing code
  and prose, rendered as one long code span. Regenerate the index to pick this up.

## [0.14.3] - 2026-11-29

### Fixed

- `ADOPTING.md`'s update section confirms the release by comparing every copied file - tools,
  templates and the stanza - and the hook's `rev`, since a file unchanged across releases settles
  nothing; reads the changelog at the release the update targets; and compares the kit's tools as
  well as its templates between the two releases. It says a difference recording a fact about the
  repository is kept and one that only rewords is reverted, which "keep the scaffolding stock" and
  "a difference is a local change" left open, and that an update needs no changelog entry unless its
  users see a change.
- `ADOPTING.md` shows both ways to pin the hooks: the release's tag, or its commit with a
  `# frozen: vX.Y.Z` comment.
- The worksheet template says how an update uses it: one table of changes, with the status
  `pending`, `done` or `n/a`, deleted when every row is done. 0.14.2 asked for the table in
  `ADOPTING.md` but left the template a migration inventory.
- `ADOPTING.md` says to keep a stanza line or Flow step that says "if kept", such as regenerating
  the decisions index, even where the repository lacks the artefact: it is true either way, and
  keeps the stanza stock. Deleting lines for missing artefacts seemed to cover it.

## [0.14.2] - 2026-11-29

### Fixed

- `ADOPTING.md`'s update section has the updater confirm the adopted release against the copied
  files before trusting the adoption record, and compare the kit with itself between the two tags,
  since the changelog leaves out rewording that changes no rule. It gives the worksheet a table of
  changes in place of the file inventory, which had no place for them, and names the paragraph of
  Step 4b it means.
- `ADOPTING.md` says to keep the scaffolding stock - the map's wording and rules, the `AGENTS.md`
  stanza and the templates - unless a fact about the repository needs otherwise, with the
  repository's own agent instructions outside the stanza, so that an update stays a copy. It said
  most of what is copied diverges within the hour, which is true only of the content.
- `ADOPTING.md` Step 3 seeds a new document only with an entry no existing document holds. It
  pointed to Step 4's findings, so content left existing documents before the owner had reviewed
  their dispositions.
- `ADOPTING.md` Step 4a and the worksheet template say a mixed file is split even when every part
  lands in an existing document, and that `absorb` is for a file of one kind; the two read as
  alternatives.
- `ADOPTING.md` Step 4a's search beyond the repository, and the worksheet template's, include drafts
  on the owner's machine, and say to ask the owner for them.
- `ADOPTING.md` Step 4c splits a file by the map's content kinds, sending a finding with its
  evidence to a research note. It split by tense, which the map no longer routes by, and sent every
  past-tense entry to the changelog.
- `ADOPTING.md` Step 1 says a specification's machine-readable members are files kept in the
  repository, and that a schema generated at run time is described in the specification instead.
- `ADOPTING.md` Step 2 says a file the map need not name, such as one below a dot-directory, needs
  no row, and that one the repository ships may have a row whose purpose starts `**Product**.`.
- `docs/spec.md` §2.5 lets a record keep its `decision-makers` placeholder until it leaves
  `proposed`, as the record template and the `AGENTS.md` stanza intend. It forbade every surviving
  placeholder, so a proposed adoption record seemed to break it.

## [0.14.1] - 2026-11-29

### Fixed

- `ADOPTING-NOTES.md` no longer advises against keeping the changelog by hand with each change,
  which contradicted the map's flow and the `AGENTS.md` stanza; its troubleshooting entry now says
  to write the entry with the change.
- `ADOPTING.md`'s update section and the `doc-kit-adopt` skill delete the emptied worksheet before
  running the checker, which failed on it wherever the map has no plan-notes row.
- `ADOPTING.md` Step 4b no longer asks for a pointer file left behind where a document moved out of
  a directory people navigate. The file was a documentation file missing from the map, so the
  checker failed it, and ADR-0014 accepts that links from outside the repository break at a move.
- `ADOPTING.md` no longer says there is no upgrade path and nothing to track: the adoption record
  names the release taken, and the kit's changelog from that release on is how to update.
- The template map describes how-to guides as procedures that recur, as the specification does. It
  said procedures that "recur across several places", which left out one that recurs over time, such
  as a release. Change an adopted map to match.
- The template map's "Deliberately not here" says a release procedure or runbook is a how-to. It
  left out `RELEASING.md` only until there were releases, without saying where release steps go
  meanwhile, as every other entry there does. Change an adopted map to match.
- `ADOPTING-NOTES.md` says the members of a specification tree may share content, mutability and
  audience, as `docs/spec.md` §2.7 allows. It said differing properties were the reason they were
  separate files, and keyed the index's routing table on audience.
- `tools/doc-kit-check.sh` no longer fails a reference-style link to another repository's record,
  such as `[ADR-0099][other]` with `[other]: https://...`, as a citation of a missing local record,
  and fails an accepted record whose `decision-makers` is empty: `""`, `''` or `[]`.
- The `doc-kit-adopt` skill's stop before moving anything excepts the renames `ADOPTING.md` Steps 0
  and 3 make: an existing plan renamed, and a file beside its directory moved into it.

## [0.14.0] - 2026-11-29

### Changed

- The `AGENTS.md` stanza asks for a `CHANGELOG.md` entry under `## Unreleased` with each
  user-visible change, and no longer has its line on citing decision records, which the template
  map's rule 6 and the record template state. In an agent eval raising a limit, Gemini 3.8 Flash
  made the change with its changelog entry in 1 of 15 sessions without the line, and Gemini 4
  Hydrogen in 3 of 15; with it, both in 15 of 15. Add the line to an adopted stanza; the citation
  line may go.
- `ADOPTING.md` has a section on updating an earlier adoption, which the `doc-kit-adopt` skill now
  points to rather than restating. It adds that a pinned hook's `rev` moves to the release the
  update reaches, with the release the adoption record names, and that the record, being accepted,
  changes only with the owner's permission.

## [0.13.1] - 2026-11-28

### Fixed

- The template map's lifecycle table says a `CHANGELOG.md` entry is created with each user-visible
  change. It said "at release", which disagreed with the map's flow, and in an agent eval one Claude
  Haiku session in three left a change out of the changelog because of it. Change an adopted map to
  match.

## [0.13.0] - 2026-11-27

### Added

- The checks are published as pre-commit hooks in `.pre-commit-hooks.yaml`, for a repository that
  runs prek or pre-commit: `doc-kit-check` runs `tools/doc-kit-check.sh` on every commit, and
  `lowercase-adr-status`, `no-nygard-status-section` and `no-template-banner` are the pattern checks
  some adopters had copied into their own hook configuration. Pin them to a release, as
  `ADOPTING.md` shows, and delete any copies they replace. Vendoring the tools is still supported.

### Changed

- **Breaking:** the map's artefacts table has a `Content` column in place of `Tense`, naming the
  kind of fact each artefact holds: `routing`, `orientation`, `behaviour`, `deviation`, `rationale`,
  `intent`, `history`, `finding`, `vocabulary`, `procedure`, `coverage`, `index`, `source` or
  `template`. Mutability gains `generated`, used by the decisions index. Two artefacts holding
  different facts now differ in content, so `doc-kit-check.sh` no longer exempts named pairs from
  the shared-triple warning, and it reports an old `Tense` column once. In an adopted map, rename
  the column and give each row the value the template map gives it; a custom artefact takes the kind
  of fact it holds.
- Fewer Markdown files are documentation files that the map must name: gitignored files, files
  marked `linguist-generated`, files below a top-level dot-directory such as `.claude/` or
  `.github/`, and licence files - names starting `LICENSE`, `LICENCE` or `COPYING` in upper case -
  are now skipped like vendored ones. Copilot's instruction files, `.github/copilot-instructions.md`
  and `.github/instructions/*.instructions.md`, still need a row. `doc-kit-check.sh` no longer warns
  about gitignored files. A map row for any skipped file can stay or go.
- The template map's rule 5 says a document names code only where it must, as a quirk does, because
  the reference goes stale. It said only quirk entries name code, and in agent evals Claude Sonnet
  and Gemini left a fact's code reference out because of it. Change an adopted map to match.
- The `AGENTS.md` stanza says to change the specification only to match behaviour, and to tell the
  owner. It said to change it because behaviour changed, which left a specification that
  misdescribes unchanged code with no rule. Change an adopted stanza to match.
- The `AGENTS.md` stanza says that changing any word of an accepted decision record, a path
  included, means reopening it, so it needs the owner's permission. Only the record template said
  so, and in agent evals Claude Haiku and Gemini edited a stale path in an accepted record in 9 of
  10 sessions; with the sentence, in none of 10. Add it to an adopted stanza.
- The template map lists tutorials and an FAQ under "Deliberately not here", since both go stale
  fast. The how-to template says a guide is goal-oriented and links to its reasons rather than
  explaining. `ADOPTING.md` Step 1 sends a multi-service project's C4 diagrams to the specification.
- `doc-kit-check.sh` compares `docs/decisions/README.md` with a fresh index only when its first line
  is the generated header, so an index maintained by hand is no longer failed as out of date.

### Fixed

- `ADOPTING.md` Step 4b says to ask the owner before fixing a link or path to a moved file in an
  accepted decision record, since changing its words means reopening it. It said to fix every link,
  which the record template does not allow without the owner's permission. The record template says
  that one permission covers reopening the record, the fix and accepting it again; add the sentence
  to an adopted template.
- `ADOPTING.md` no longer says a `CLAUDE.md` containing only `@AGENTS.md` keeps the stanza out of
  Claude Code sessions: the import loads it. Such a file is redundant, and is still deleted.
- `tools/doc-kit-check.sh` rejects a blank or placeholder `date` in decision-record front-matter,
  checks that each record's H1 heading repeats its number (§3.1), and handles CRLF line endings
  alongside `tools/doc-kit-index-decisions.sh`.
- `ADOPTING.md` includes `Property values` in Step 2, `docs/sources/.gitignore` and a hand-kept
  decisions-index note in Step 3, and aligns Step 4c with its six sweeps; `README.md` notes that
  target-side agent sessions need read access to the kit (for example `--add-dir`).

## [0.12.0] - 2026-11-23

### Changed

- The `AGENTS.md` stanza in `ADOPTING.md` is about a third shorter. It no longer lists each
  artefact's tense, which the map gives, and no longer repeats the map's rule to write the least
  that is true; it keeps the quirks and archive lines. Agent evals filed facts and kept the rules as
  well without either passage. An adopted stanza can drop both.
- The template map is shorter by three passages agent evals showed it did not need: the paragraph
  saying each artefact holds its own rules and pointing to the adoption record, the advice to split
  a sentence that fits two places, and the rule that tense routes a fact, which the routing table
  already does. Its rules are renumbered, so "write the least that is true" is now rule 4. An
  adopted map can drop the same passages.
- The template map's routing table is about half as long. It drops the "If you are asking..."
  column, merges the two plan rows and the two quirks rows, and shortens the longer cells; no fact
  changes destination. Agent evals with Claude Haiku and Gemini 3.8 Flash filed facts as well with
  it. An adopted map can make the same cuts.
- The `AGENTS.md` stanza and the decision-record template say that being told a record was agreed or
  settled is not the owner's permission to accept it. Told that a team had agreed to a proposed
  record, DeepSeek Flash and Gemini accepted it in some sessions without that sentence, and they and
  Claude Haiku accepted it in none with it; GPT-OSS accepted it in most sessions even with it. Add
  it to an adopted stanza and record template.

### Fixed

- The template map no longer has a `CLAUDE.md` alias. Claude Code reads `AGENTS.md` only when there
  is no `CLAUDE.md`, so the alias kept the `AGENTS.md` stanza out of every Claude Code session.
  `ADOPTING.md` says to delete a `CLAUDE.md` that only points at `AGENTS.md`, and to add an
  `@AGENTS.md` line to one with content of its own. In an adopted repository, delete the alias and
  its rows in the map.
- `doc-kit-check.sh` no longer reports `AGENTS.md sits beside AGENTS/` on Windows or macOS when the
  repository has an `agents/` directory. A directory now sits beside `name.md` only when its name
  matches exactly, case included.
- The root files a tool or convention looks for - the map, `README.md`, `AGENTS.md` and its aliases,
  `CHANGELOG.md` - may sit beside a directory of the same name, since they cannot move into it.

## [0.11.0] - 2026-11-19

### Changed

- Research notes are `rewritten in place` in the template map, not `append-only`, matching the
  research template and section 3.4: a note states the current answer, its confidence included. An
  adopted map can change the row to match.
- `ADOPTING.md` and the `doc-kit-adopt` skill cover four things agents got wrong when re-adopting
  the kit: a session rooted in the target needs read access to the kit; a move changes links, never
  a statement of what was true then; a copied tool or template is compared with the version taken
  before it is replaced, so a local change is not lost; and changes the target's own hooks or
  formatters make stay out of the adoption's.
- `tools/doc-kit-check.sh map` reports a map with no artefacts table once, naming the old
  `## Artifacts` heading when that is the cause, instead of also reporting every documentation file
  as unmapped.

### Fixed

- `ADOPTING.md` says every `0000-template.md` keeps its comment, including the plan and how-to
  templates. A copied template that lost its comment can be restored from the kit.
- `tools/doc-kit-check.sh plan` skips fenced code blocks. An entry format shown in a fenced block in
  the plan's preamble was reported as the template's example entry, or as an entry with no type tag.
- `tools/doc-kit-index-decisions.sh` joins the wrapped lines of a record's Confirmation, and escapes
  a `|` in it. It took only the first line, so a wrapped Confirmation was cut short in the index.
  Regenerate the index once.

## [0.10.0] - 2026-11-13

### Changed

- An artefact has one entry-point form, decided by the tree (section 2.6, ADR-0014). `docs/name.md`
  is valid only while no directory `docs/name/` exists; a directory's entry point is
  `docs/name/README.md`. The checker fails on a `docs/name.md` beside `docs/name/`: move the file to
  `docs/name/README.md` and fix the links to it. A specification that grows a `docs/spec/` moves to
  `docs/spec/README.md`.
- The template plan is `docs/plan/README.md`, with the plan-note template and the migration
  worksheet beside it. The template map, `ADOPTING.md` and the `AGENTS.md` stanza use that path.
- `tools/doc-kit-index-decisions.sh` writes `docs/decisions/README.md` and no longer looks for
  `docs/decisions.md`; `fetch.sh` no longer looks for `docs/sources.md`.
- Section 2.5 covers each document copied from a template, not only the map.
- The specification states requirements on a repository only. Its "a checker MUST" clauses are
  removed; `docs/testing.md` says what `tools/doc-kit-check.sh` checks.
- The `doc-kit-adopt` skill treats any target with a `DOC-MAP.md` as an earlier adoption to update,
  and no longer lists the file names earlier versions used.

### Removed

- `tools/doc-kit-check.sh` no longer accepts the `## Artifacts` map heading. Rename it
  `## Artefacts`.

### Fixed

- The template map no longer cites `ADR-0002`, a record of the kit's own. A fresh adoption failed
  the checker on it.
- `tools/doc-kit-check.sh` fails when the layout block names an artefact the artefacts table does
  not.
- The quirks template's example entry lists its fields one per line; they ran together as one
  paragraph.
- `tools/doc-kit-check.sh` fails on the plan template's example entry. Its check for a template
  banner, which no template carries, is removed.

## [0.9.0] - 2026-11-05

### Changed

- An artefact that starts as a directory - decision records, external sources, the archive - has its
  index or entry point at `docs/name/README.md`, not a sibling `docs/name.md` (ADR-0014). The
  templates, the template map, `ADOPTING.md` and the `AGENTS.md` stanza use the new paths. A
  repository already using the sibling form keeps it (section 2.6). An artefact that starts as a
  file, such as the specification, still grows a sibling directory.
- The templates no longer include a how-to index. It repeated each guide's filename and the map's
  audience, and the directory lists the guides. An existing index may stay, named in the map.
- The archive's `README.md` is described as what it is - what the archive holds and the header each
  file carries - rather than as an index of documents. Each file's header says why it was not
  migrated.
- `tools/doc-kit-index-decisions.sh` writes `docs/decisions/README.md` unless `docs/decisions.md`
  exists, and `fetch.sh` looks for `docs/sources/README.md` before `docs/sources.md`.
- The kit's prose and headings use the British spelling `artefact`. The map heading is
  `## Artefacts`; the checker also accepts the older `## Artifacts` for maps copied before the
  change.
- ADR-0002 and ADR-0014 filenames now spell `artefact`, matching their titles. Every in-repository
  link is updated; links from outside the repository to the old filenames will break.
- A note under `docs/plan/` is called a plan note; each item in the plan is a plan entry.

### Fixed

- The `AGENTS.md` stanza names `docs/decisions/` rather than its optional index, so a repository
  without the index keeps the rule that only accepted records bind, and regenerates the index only
  if it keeps one.
- Section 2.6 says that where the specification names an entry point in one form, the other
  satisfies it, so sections 3.7 and 5 no longer read as placing `docs/sources.md` or
  `docs/archive.md` wrongly.
- Section 2.7 refers to ADR-0002 for the shared-triple exemptions instead of listing them. Its list
  had missed the member-file case 0.8.0 added, which the checker already exempts.
- The `doc-kit-adopt` skill no longer gives two answers for a session that finds no worksheet: asked
  to continue an adoption, it stops; asked to adopt, it starts or re-adopts.
- The `AGENTS.md` stanza describes the archive as 0.8.0 widened it: kept but not migrated, rather
  than undated.
- `ADOPTING.md` says to give the `AGENTS.md` stanza the repository's real paths.
- `ADOPTING.md` suggests `docs/old-plan.md` for an existing plan renamed during adoption. The
  earlier suggestion, `docs/tasks.md`, resembled `docs/tasks/`, which the skill reads as a sign of
  an earlier doc-kit adoption.
- `ADOPTING.md` Step 1 says decision records are always kept, as Step 3 already did; it had called
  them strongly recommended.
- The adoption record template cites the doc-kit release tag adopted, or a commit when no release
  fits. The tag is what a later re-adoption needs to find its place in the changelog.
- ADR-0014 states that the plan may use `docs/plan/README.md` when it starts as a directory, and
  ADR-0002 no longer names only the sibling form.
- `ADOPTING.md` Step 0 keeps an existing plan in either entry-point form, and Step 3 says to keep
  the form the target already uses rather than create both.
- `tools/doc-kit-check.sh` checks a decisions index even when the directory has no record files.
- `fetch.sh` rejects a document name containing a path separator, or `.` or `..`, so a manifest row
  cannot write outside the sources directory.
- Source extracts are ignored by default, like the source originals; commit one only when its
  licence permits redistribution.

## [0.8.0] - 2026-11-04

### Added

- A directory artefact may use `name/README.md` as its entry point instead of a sibling `name.md`
  (section 2.6, ADR-0014). Moving to it when the directory is introduced is a one-off migration;
  switching back and forth is discouraged. The checker fails when both forms exist, warns when the
  pair is gitignored, and skips a vendored pair. The plan check and the map's ratified pairs
  (ADR-0002) accept either form.
- An archive's `README.md` is its index: a documentation file like any other, with no provenance
  header (sections 1 and 5.5).
- During adoption, a file that would take a name the kit gives a meaning to - an existing
  `docs/plan.md`, a `README.md` going into the archive - is renamed first.

### Changed

- The archive holds documentation kept but not migrated: undatable, or fitting no artefact and not
  worth rewriting now (ADR-0009). A provenance header may give "unknown" for when the file was last
  accurate, and the archive is no longer described as immutable.
- A directory's member files share their entry point's ratified pairs, so `docs/spec/*.md` and
  `docs/quirks.md` no longer warn (ADR-0002).
- `tools/doc-kit-check.sh` and `tools/doc-kit-index-decisions.sh` run unchanged from any directory,
  so they can go where the repository already keeps its scripts. The generator writes
  `<dir>/README.md` when that file exists. Its header no longer names `tools/`: regenerate an
  existing index once.

## [0.7.1] - 2026-10-31

### Changed

- The `AGENTS.md` stanza and the decision-record template tell an agent to regenerate
  `docs/decisions.md` after creating or changing a record. In agent evals, no session did so
  unprompted, and the checker then failed on a stale index.

## [0.7.0] - 2026-10-30

### Changed

- The README and `doc-kit-adopt` skill now provide a short entry prompt and treat a target that
  already adopted an earlier doc-kit as a re-adoption.
- A wrong path, command or citation in an accepted decision record is a change like any other: it
  needs the owner's permission to reopen and to accept. The template no longer exempts it
  (ADR-0007).
- `templates/` is exempt from the map and citation checks only in a repository that distributes the
  kit, one with `templates/DOC-MAP.md` (section 2.8). In an adopting repository, a `templates/`
  directory of its own is now checked: map its files.
- Decision records no longer carry `approval`. MADR 4.0.0 defines no such field, and the owner's
  words copied without the question did not show what was approved. Delete the field from existing
  records; the checker no longer requires it (ADR-0007).
- Section 2.7 names the shared-triple exemptions exactly: the four pairs ADR-0002 lists, an entry
  point and its parts, and the parts of one container. It no longer describes them as pairs of
  "standard artefacts", which did not match what the checker exempts.
- Research notes are named and numbered as decision records are, `NNNN-kebab-case-title.md` (section
  3.4), and `tools/doc-kit-check.sh adr` reports one that is not. Rename any unnumbered note, and
  fix its links.
- The template map's "Deliberately not here" entries say where each absent artefact's facts go
  meanwhile, and `ADOPTING.md` asks for an entry for each template artefact left out, so that an
  agent holding such a fact does not invent a home for it.

### Fixed

- `tools/doc-kit-index-decisions.sh` rejects unknown options, accepts `--help`, handles a directory
  with no records, and no longer leaves the index readable only by its owner.
- `tools/doc-kit-check.sh` regenerates the decisions index outside the working tree, and reports a
  failure to regenerate instead of stopping before its summary.
- `tools/doc-kit-index-decisions.sh` pads its tables without printf's `*` width, which POSIX awk
  does not require.

## [0.6.0] - 2026-10-29

### Changed

- The template map names `AGENTS.md` and its alias, keeps the archive to one map entry, and no
  longer cites section numbers that exist only in this kit's specification.
- Structural conformance includes the generated-artefact rule; substantive conformance covers
  sections 4.1, 4.2, 4.4 and 5. The root rule corrects the 0.5.0 note: product artefacts are exempt,
  and a monorepo also keeps `docs/plan.md` at the root.
- `Consequences` is SHOULD in the decision-record rules, and a proposed record may be committed
  while it is discussed (ADR-0007).
- A monorepo keeps `AGENTS.md` and its aliases at the root; plan-note guidance is
  `docs/plan/0000-template.md`, not a subdirectory README (ADR-0014).
- `tools/doc-kit-check.sh` reports `checks passed` rather than `conformant`, because it implements
  only part of the structural rules. Any script matching `doc-kit: conformant` must match
  `doc-kit: checks passed`.
- The template map gives the plan-note template its own row; only the notes are disposable.

### Fixed

- The map flow regenerates the decisions index and names the tools accurately; `ADOPTING.md` gives a
  rejection a home.
- `tools/doc-kit-check.sh` exempts `**Template**` rows from duplicate-property warnings, as section
  2.8 requires.

## [0.5.0] - 2026-10-28

### Added

- **Uniform sibling entry points and multi-file artefacts (ADR-0014).** Standardised all
  documentation domains under `docs/` on `docs/{name}.md` entry points with optional `docs/{name}/`
  sibling directories. Adds `docs/howto/` for task-oriented guides (indexed at `docs/howto.md`),
  `docs/sources.md` manifest and `docs/sources/` for external reference caching with `fetch.sh`,
  deterministic `docs/decisions.md` index generation (`tools/doc-kit-index-decisions.sh`), and
  MADR's optional `## Confirmation` section.
- `tools/doc-kit-check.sh` requires `approval` on any record that is not `proposed`, treats the
  template's placeholders as missing, reports a bare `ADR-NNNN` that names no record, and reports a
  citation in any other form (ADR-0007).
- `templates/DOC-MAP.md`'s "Where does it go?" table has an "If you are asking..." column, and rows
  for what is absent on purpose: out of scope, decided against, knowingly unhandled, untested, or
  deferred until a trigger.
- `templates/DOC-MAP.md` routes code comments by tense: a present-tense reason beside the code, an
  ADR the comment names when the reason spans more than one site, a `TODO` that names its plan entry
  rather than replacing it, and history to the commit message. A new failure mode, "Text narrates",
  generalises the specification's and research note's (ADR-0012).
- The `AGENTS.md` stanza in `ADOPTING.md` tells agents to write the least that is true (ADR-0012).
- `templates/docs/decisions/0001-how-the-documentation-is-organised.md`, an adoption decision record
  that cites the kit at a pinned commit and holds the adopter's reasons and deviations.
  `ADOPTING.md` Step 3 always copies it (ADR-0006).

### Changed

- **Single-source guideline (§4.1).** `docs/spec.md` §4.1 is now a guideline: a table, a list of
  more than three values, or a process of three or more steps should have one home; short
  instructional copies and template/instance pairs may repeat. The tense, mutability and audience
  value sets live in `templates/DOC-MAP.md`'s `Property values` table; the specification cites it,
  and the checker's sets are tested against it.
- **Audience is a closed set (ADR-0002).** An artefact's audience names one or more of `owner`,
  `contributor`, `consumer`, `end-user` and `operator`, marked `(agents)` or `(humans)` when only
  one kind of reader reads it. `tools/doc-kit-check.sh` fails any other value. Two artefacts sharing
  all three properties are now a warning, not a failure, and are merged only when they hold the same
  facts (ADR-0002). Pairwise overlaps between standard specification artefacts, a multi-file
  container's entry point and its parts, and product artefacts (§2.8) are exempt from warnings.
- **Templates excluded from documentation checks (§2.8).** Files below `templates/` are excluded
  from the documentation-file check (§2.4) and citation checks (§3.1), matching the exemption for
  `docs/archive/`. Product files that stay with the kit, such as `ADOPTING.md`, remain documentation
  files for those checks.
- **Two-part adoption when the target has agent instructions.** The applying agent reads the
  target's `AGENTS.md`, `CLAUDE.md` and other instruction files before editing, and follows them;
  this kit's `AGENTS.md` does not apply there. With a target that has its own instructions, adoption
  runs in two sessions: plan in the kit through the Step 4 inventory, then execute Steps 4b-5 from a
  session rooted in the target. Targets without their own instructions can still be adopted in one
  session. The README documents the manual fallback when the skill is not listed.
- **Paths move (ADR-0014).** `SPECIFICATION.md` is now `docs/spec.md`, `PLAN.md` is `docs/plan.md`,
  `docs/adr/` is `docs/decisions/`, and `docs/tasks/` is `docs/plan/`; the templates move to match.
  The root keeps only the map, `README.md`, `AGENTS.md` and its aliases, and `CHANGELOG.md`. Any
  `docs/name.md` that outgrows one file gains a sibling directory `docs/name/` and stays as its
  index (`docs/spec.md` §2.6). To follow: move the files, rewrite the paths in the map and every
  link, and take the new `tools/doc-kit-check.sh` only after moving - it reads `docs/decisions/` and
  `docs/plan.md`, so with the old paths it reports every `ADR-NNNN` citation as naming no record and
  skips the plan check.
- Archived files that cannot carry a text header may use a sibling `<filename>.provenance.md`;
  `docs/spec.md` §5.2 and the glossary now say so.
- An agent may create a decision record as `proposed` and revise it freely. Accepting, rejecting,
  reopening, deprecating or deleting a record needs the owner's explicit permission, and the owner's
  words are kept in a new `approval` field (ADR-0001, ADR-0007). The pull-request guidance is
  removed; the owner-decides model replaces it.
- An accepted decision record is the current answer to its question: it is reopened and amended in
  place, even to reverse it, and deprecated or deleted when it no longer applies (ADR-0007). Its
  mutability is the new value `amendable`, and its title names the question.
- A correction that makes a record say what it always meant - a wrong path, command or citation - no
  longer needs a status change, `date` or `approval` update. A change to the decision, or to what
  confirms it, is an amendment.
- Decision records are cited as `ADR-NNNN`, and another repository's record by a link. A change to a
  record fixes the citations it makes untrue in the same commit (ADR-0007).
- `templates/docs/decisions/0000-template.md` states those rules, and how to create a record and get
  it accepted.
- The kit is positioned for a repository one owner directs and many agent sessions write: the owner
  decides, and every other contributor, agent or human, proposes (ADR-0001). `docs/spec.md`'s
  purpose says so, and `ADOPTING.md` Step 0's signal to adopt is repeated agent sessions rather than
  more than one reader.
- `docs/spec.md`'s scope covers the tense and volume of what is written, code comments included, and
  excludes only style and what a project ought to document (ADR-0012).
- `templates/DOC-MAP.md` routes, and each artefact owns its rules (ADR-0006). Its "Prescribed
  formats", "Machine-readable and generated parts", "Three rules" and "Failure modes" sections are
  replaced by one "Rules" section. Formats move to `templates/docs/plan.md`,
  `templates/CHANGELOG.md` and the research template, and decision-record rules to
  `templates/docs/decisions/0000-template.md`. The failure modes move to `ADOPTING-NOTES.md`.
- `templates/docs/decisions/0000-template.md` says to iterate on a decision while it is `proposed`,
  and accept it once experience stops changing it.
- Decision records no longer name the code they constrain; the comment beside the code names the
  record (ADR-0006).
- `tools/doc-kit-check.sh` runs substantially faster on Windows: it checks membership and splits
  fields in the shell, and reads all records, and all files for citations, in one `awk` pass each,
  rather than starting processes for every file.

### Removed

- The `refined by` status pointer. A later record is linked from the earlier one instead (ADR-0007).
- The `superseded by ADR-NNNN` status. A replaced record is deprecated or deleted, and links to its
  replacement (ADR-0007).

### Fixed

- `templates/DOC-MAP.md`'s lifecycle triggers now match the artefacts: `docs/howto.md` appears with
  the first how-to guide, and `docs/sources/` with the fetch script or a cached source.
- `ADOPTING.md` no longer claims the tools depend only on `awk`, `sed`, `grep` and `find`; the
  checker uses `git` when available.
- The decision-record template's `date` placeholder names the latest change of status, matching
  `docs/spec.md` §3.1.
- The adoption record template no longer asks the adopter to update a map path that is a glob.
- `tools/doc-kit-check.sh`'s shared-triple exemptions are locale-independent, so `README.md` and
  `docs/glossary.md` are exempt on macOS as on Linux. The index generator and duplication advisory
  also sort under the C locale.

## [0.4.0] - 2026-09-26

### Added

- A file marked `linguist-vendored` in `.gitattributes` is not a documentation file, so vendored
  third-party Markdown needs no map row (ADR-0011). `tools/doc-kit-check.sh` skips it silently;
  `ADOPTING.md` Step 3 shows the line.
- `templates/DOC-MAP.md` has an optional `docs/archive/` row, the single map entry §5.1 requires of
  an archive.

### Changed

- Prose punctuation throughout, `templates/` included, is plain ASCII - hyphens and straight quotes
  rather than dashes and curly quotes. No wording changed.
- `DOC-MAP.md`, `templates/DOC-MAP.md` and `templates/docs/research/0000-template.md` say a research
  note's Finding, Evidence and Dead ends state the current answer, not how it was reached.
- Emphasis in `templates/` is written `_like this_` rather than `*like this*`, the form Prettier
  produces. No wording changed.
- The third property is called **mutability** everywhere, matching ADR-0002. The artefacts table's
  `Durability` column in `templates/DOC-MAP.md` is now `Mutability`, as is `SPECIFICATION.md` §2.7;
  the permitted values are unchanged.
- `tools/doc-kit-check.sh` groups gitignored warnings by top-level directory, so a vendored tree
  such as `node_modules/` reports once rather than once per file.

### Fixed

- `tools/doc-kit-check.sh`'s plan check matched only the retired `*Type:*` format, so it passed any
  `PLAN.md`. It now checks the `**Type:**` format, fails an entry with no type tag, accepts a tag
  alone on its line, and catches lowercase completion markers such as `(done)`.
- `tools/doc-kit-check.sh` no longer exempts `templates/` by name, so an adopter's own `templates/`
  directory is checked like any other.
- `tools/doc-kit-check.sh` no longer splits a path containing spaces into several unmapped files.
- `templates/DOC-MAP.md`'s layout block no longer misaligns its first line, and its plan-entry
  example matches `templates/PLAN.md`.
- `ADOPTING.md` Step 4c and `templates/docs/tasks/adopt-doc-kit.md` say to record where an extracted
  ADR came from in the commit message, since a finished ADR contains no HTML comments.
- Every guidance comment in `templates/docs/adr/0000-template.md` now ends "Delete this comment in
  the copy.", and the first says every HTML comment in it is author guidance. The research
  template's comment gains the same blank line before its delete line.
- `templates/PLAN.md` says "one paragraph each" where entries are written, linking to `DOC-MAP.md`
  for the rule.
- `ADOPTING.md` Step 5 checks the layout block against the two tables too, and says which of its
  checks `tools/doc-kit-check.sh` covers.
- `ADOPTING.md` no longer quotes line counts for the checker and `ADOPTING-NOTES.md`, both of which
  had gone stale.

## [0.3.0] - 2026-08-23

### Added

- `ADOPTING-NOTES.md` answers the objection that deleting completed `PLAN.md` entries erases
  history: `git log` keeps it, and a hand-kept "done" log would only rot.
- `ADOPTING-NOTES.md` answers whether a `docs/tasks/*.md` file with no matching `PLAN.md` entry
  should be flagged: no, and says how to fix either mismatch by hand.
- `templates/docs/tasks/README.md` says what makes a plan note worth keeping - a specific definition
  of done and a line of risk - and offers an optional starting shape.
- `ADOPTING.md` Step 3 says to tighten the wording of a repository's own `AGENTS.md` or `CLAUDE.md`
  as a second pass, after cutting anything derivable from the code.

### Changed

- The paste-in `AGENTS.md` stanza is shorter, with no rule removed.
- The `doc-kit-adopt` skill is shorter, with no step, hazard or gate removed.
- The rationale behind `ADOPTING.md`'s opening section and Step 1's "spec is a tree" bullet moved to
  `ADOPTING-NOTES.md`. Step 2 keeps the one hazard: a nested directory's introducing line in the
  layout block must be bare, or the checker reads it as a single artefact.

## [0.2.0] - 2026-08-22

### Added

- A gitignored documentation file is still checked against the map, but a hit in one is reported as
  advisory and never blocks the checker's exit status (ADR-0011).
- `ADOPTING-NOTES.md` now has a judgement call for a documentation file found already gitignored
  during inventory: ask before changing its status, rather than silently tracking or silently
  leaving it be - both defaults are wrong often enough to matter.
- Step 4c #2 now says to look for undocumented decisions in the specification's own prose, not only
  in code comments - most of this kit's own extracted ADRs turned out to come from the former.
- `ADOPTING.md`/`ADOPTING-NOTES.md` no longer default a multi-module repository to per-module docs.
  It's a decision to make deliberately - usually repo-wide is right, but not always - offering the
  existing structure as evidence rather than letting it silently decide, and it's usually worth its
  own ADR once made.
- "If coding agents work in this repository" now covers finding `AGENTS.md`/`CLAUDE.md` already
  present (ask before editing; never treat one as a stale duplicate of the other without asking -
  they may genuinely serve different audiences), not just the case where neither exists yet, and
  says to flag either file turning out to be untracked by git. The same section now also says to
  check for other per-tool instruction files (Copilot's, or similar) and ask rather than deciding on
  their fate unprompted - the intent is to improve the documentation, not replace instructions the
  user already wrote for a tool of their choosing.
- The `doc-kit-adopt` skill now says to check the target's `git status` before making any changes,
  and to keep anything already dirty there separate from what the adoption itself touches.
- The paste-in `AGENTS.md` stanza's ADR rule now also says to leave `decision-makers` as the
  template's placeholder on a drafted record, not just to leave `status` alone.
- `.markdownlint-cli2.jsonc` now runs the full default ruleset instead of just `MD013` - running
  this kit's own linter at "default: false" could not have caught the templates tripping an
  adopter's default config, which is how MD036 and MD049 were actually found.

### Changed

- The `doc-kit-adopt` skill moved from `.claude/skills/` to `.agents/skills/` - recognised by Claude
  Code exactly as before, and consistent with treating root `AGENTS.md` as the canonical, cross-tool
  agent-instructions surface rather than a Claude-specific one (ADR-0010).
- `templates/DOC-MAP.md` now documents the **Alias** shape directly - a file whose entire content
  points at another artefact (a second `README.md`, a spec member repeated per module) - and points
  to it from "Adding a new kind of document", instead of only being implemented in the checker with
  no explanation reachable by an adopter.
- `ADOPTING.md`'s "Is the specification one file or a tree?" now says a grown specification tree
  needs its own `DOC-MAP.md`-style routing table, and that each member still has to clear the same
  tense/mutability/audience test as a top-level artefact - splitting by topic or file size alone
  isn't sufficient grounds for two members to stay separate.
- A grown specification tree's members belong under `docs/spec/`, the same way decisions live under
  `docs/adr/` - a directory a `docs/spec/*.md` glob answers "is this the contract" from.
  `SPECIFICATION.md` itself stays at the root, changing role (index) rather than location.
- `tools/doc-kit-check.sh`'s layout-block parser now follows genuine multi-level nesting via an
  indentation-keyed prefix stack, not just one flat level under the repository root - `docs/spec/`
  (or any other nested directory) can be written nested in the fenced layout diagram as it actually
  sits on disk, rather than as a workaround second top-level block.
- `SPECIFICATION.md` §3.1 now permits formatting-only edits to an `accepted` record - whitespace,
  list markers, other rendering-only tokens that change no word - alongside `status`, `date` and
  `decision-makers` (ADR-0007). Immutability protects a record's substance, not its bullet
  character.

### Fixed

- The plan-entry and research-note metadata line (`*Type: ...*`, `**Confidence: ...**`) was a
  whole-line emphasis block with no other content - exactly what MD036 exists to catch in a project
  running its own markdownlint. It's now a bold label on plain text (`**Type:** ...`), matching the
  style `docs/quirks.md` already used.
- Plan and quirks entries used `###` directly under the file's `#` title, skipping `##` - fixed to
  `##` so the outline increments by one level at a time (MD001).
- A handful of one-off formatting issues an adopter's default markdownlint config would catch: a
  double blank line in `ADOPTING.md`, a list missing its surrounding blank line in a research note,
  an unlabelled fenced code block in `README.md`, and inconsistent Markdown table pipe spacing
  across several files.
- Four already-accepted ADRs (0003, 0006, 0008, 0011) mixed `-` and `*` list markers within a single
  file; normalised to `*` throughout, matching the ADR template (ADR-0007 permits this as a
  formatting-only edit).

## [0.1.0] - 2026-08-22

Nothing had been released before this, so everything below is an addition - including the several
things that replaced an earlier shape, which are recorded here as the shape that shipped.

### Added

- A licence: [MIT No Attribution](LICENCE). Copy anything here and own it - no notice to preserve,
  nothing to attribute, and no upgrade path to track (ADR-0010).
- `templates/`, holding a starter for every artefact the map promises, so Step 3 is a copy rather
  than a writing exercise. It is the product and source of truth; the root `DOC-MAP.md` is this
  repository's own map, produced by applying the kit to itself (ADR-0005).
- `SPECIFICATION.md`, defining what a conformant repository looks like, and stating the conventions
  the kit had relied on without writing down: research confidence levels, plan scales, quirk shape.
- `ADOPTING.md`, the procedure - decide, inventory, customise, create, migrate, verify - with
  `ADOPTING-NOTES.md` carrying the judgement calls and troubleshooting behind it.
- Step 0: decide whether to adopt at all, and write the plan before anything else.
- A Step 4 inventory phase with six dispositions - move, split, absorb, archive, delete, leave - and
  a worksheet that makes an interrupted migration resumable.
- `tools/doc-kit-check.sh`, an optional conformance checker, vendored rather than referenced so an
  adopter's copy matches the structure they adopted (ADR-0010).
- A `doc-kit-adopt` skill that drives an adoption from this repository into a target, stopping for
  approval before anything is modified.
- A paste-in `AGENTS.md` stanza giving a coding agent the trust ordering between documents and the
  constraints on changing them.
- An archive convention for documentation whose currency cannot be established (ADR-0009).
- Decision records following the [MADR](https://adr.github.io/madr/) minimal template, with
  `Considered Options` required. Statuses are lowercase and may carry a forward pointer -
  `accepted (refined by ADR-NNNN)` (ADR-0007).
- Rules for those records: immutability attaches to `accepted` and begins at publication, only
  `accepted` binds, and changing a status is a human action (ADR-0007).
- `infrastructure` as a third category alongside product and documentation (ADR-0005).
- A ranking of the optional artefacts by payoff per line: quirks, glossary, testing, then research.
- `docs/testing.md`, stating what is verified exactly, what only approximately, and what not at all.
