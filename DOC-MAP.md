# Documentation map

This is the map. It describes what each document in this project is for, who reads it, how long it
lives, and - the question it exists to answer - **where a given fact belongs**.

Start here when you have something to write down and are not sure which file it goes in.

> This repository's product _is_ documentation structure, which makes two things easy to confuse.
> The test is what a file is **about**: product describes the adopter's repository, documentation
> describes this one. The artefacts table marks which is which. `docs/spec.md` is documentation
> despite concerning adopters, because it describes the product rather than being it
> ([ADR-0005][adr5]).
>
> A third category is not mapped at all: **infrastructure** - `.gitattributes`, the hook config -
> which configures this repository and never reaches an adopter ([ADR-0005][adr5]).
>
> `templates/DOC-MAP.md` and this file share a name and nothing else: that one is the template, this
> one an instance.

## Where does it go?

The kind of sentence you are writing usually settles it:

| If you are writing...                          | It belongs in                                                     |
| ---------------------------------------------- | ----------------------------------------------------------------- |
| "a conformant repository does X"               | `docs/spec.md`                                                    |
| "we chose X because Y"                         | an ADR                                                            |
| "source A says X, and I checked"               | a research note                                                   |
| "X used to be Y, now it is Z"                  | the changelog                                                     |
| "we should do X"                               | the plan                                                          |
| "here is how you adopt this"                   | `ADOPTING.md`                                                     |
| "here is why the procedure is shaped this way" | `ADOPTING-NOTES.md`                                               |
| "here is the text an adopter starts from"      | `templates/`, never restated in prose                             |
| "this code is like this because..."            | a comment beside it, or an ADR it names if the reason spans files |
| "this code used to..."                         | the commit message, never a comment                               |
| "this code should also..."                     | the plan; a `TODO` names the entry                                |
| "X means Y here"                               | the glossary                                                      |
| "run step 1, then step 2"                      | a how-to guide (`docs/howto/`)                                    |
| "an agent working here needs to know X"        | `AGENTS.md` if routing or a hazard, else the fact's own document  |
| "source A was retrieved from URL B"            | `docs/sources/`                                                   |
| "this is how each document is used"            | this file                                                         |

If a sentence seems to fit two places, it is usually two sentences. Split it and file each half.

## Layout

```text
DOC-MAP.md               this file - the map
README.md                orientation, one screen, links outward
AGENTS.md                orientation for coding agents - routes here
CHANGELOG.md             what shipped
ADOPTING.md              product - the procedure for applying the kit to a repository
ADOPTING-NOTES.md        product - the reasoning behind that procedure
templates/               product - the documents an adopter copies and customises
tools/                   product - the conformance checker and decision-index generator, optional and vendored
.pre-commit-hooks.yaml   product - the checks as hooks an adopter pins to a release
.agents/skills/*/SKILL.md  product - drives an adoption from here into another repository
docs/
  spec.md                what a conformant repository looks like
  plan/README.md         single ranked backlog, entries tagged bug/debt/feature/docs
  plan/*.md              plan notes for one entry
  decisions/README.md    index of decision records, generated
  decisions/*.md         decisions, numbered, accepted only by the owner
  research/*.md          sourced findings, with confidence levels
  glossary.md            project vocabulary
  testing.md             what the checker verifies, and what it does not
  howto/*.md             recurring procedures, such as running the agent evals
  sources/README.md      external reference manifest: URLs, retrieval dates, checksums
  sources/               external material: fetch script and cached originals
```

The specification is one file. It will stay one file for as long as it is comfortable to read end to
end. The checker, `tools/doc-kit-check.sh`, enforces it but is not part of it.

## Artefacts

| Artefact                    | Purpose - and the standard it follows, if any                                                                                                                                                                                                           | Content     | Mutability         | Audience                     |
| --------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------- | ------------------ | ---------------------------- |
| `DOC-MAP.md`                | This map: what each document is for, and where a fact belongs. **No standard**; nearest practice is a `docs/README.md` index, with [Diátaxis](https://diataxis.fr) supplying the rationale for splitting docs at all                                    | routing     | rewritten in place | contributor                  |
| `README.md`                 | Orient a newcomer fast. Loose convention; [Standard Readme](https://github.com/RichardLitt/standard-readme) is the nearest written spec                                                                                                                 | orientation | rewritten in place | owner, contributor, consumer |
| `AGENTS.md`                 | **Loaded every session**. Routes a coding agent to this map, and names the hazards specific to working here. Convention: [agents.md](https://agents.md)                                                                                                 | routing     | rewritten in place | contributor (agents)         |
| `docs/spec.md`              | What a conformant repository looks like - the contract a checker checks against. **No standard for the file.** Uses [RFC 2119](https://www.rfc-editor.org/rfc/rfc2119) keywords for requirement strength                                                | behaviour   | rewritten in place | consumer, contributor        |
| `ADOPTING.md`               | **Product. Source of truth, not description** - the procedure half of what the kit ships. A how-to in [Diátaxis](https://diataxis.fr) terms                                                                                                             | procedure   | rewritten in place | consumer                     |
| `ADOPTING-NOTES.md`         | **Product.** The reasoning behind the procedure - judgement calls, how far to trust each convention cited, what the rules prevent                                                                                                                       | rationale   | rewritten in place | consumer                     |
| `templates/*`               | **Product. Source of truth, not description** - the artefact half. Copied into the adopter's repository and customised there                                                                                                                            | template    | rewritten in place | consumer                     |
| `.agents/skills/*/SKILL.md` | **Product**. Drives an adoption from here into another repository, routing to `ADOPTING.md` and holding the approval gate. Never copied to an adopter                                                                                                   | procedure   | rewritten in place | consumer (agents)            |
| `tools/*`                   | **Product.** The conformance checker and the decision-index generator - what `docs/spec.md` says, made executable. Vendored into adopting repositories, or the checker run from a pinned hook, and optional there. **Source of truth, not description** | behaviour   | rewritten in place | consumer, contributor        |
| `.pre-commit-hooks.yaml`    | **Product.** The checker and three pattern checks as pre-commit hooks, for an adopter that pins them to a release instead of vendoring (ADR-0010). Repeated as local hooks in `.pre-commit-config.yaml`                                                 | behaviour   | rewritten in place | consumer                     |
| `docs/decisions/README.md`  | Index of decision records. Generated by `tools/doc-kit-index-decisions.sh` (§3.1, §4.3)                                                                                                                                                                 | index       | generated          | owner, contributor           |
| `docs/decisions/*.md`       | Why we chose this. **Real convention:** [MADR](https://adr.github.io/madr/) minimal template, after Nygard 2011; see also [adr.github.io](https://adr.github.io) and [adr-tools](https://github.com/npryce/adr-tools)                                   | rationale   | amendable          | owner, contributor           |
| `CHANGELOG.md`              | What shipped, visible to adopters. **Real standard:** [Keep a Changelog](https://keepachangelog.com) + [SemVer](https://semver.org)                                                                                                                     | history     | append-only        | consumer                     |
| `docs/plan/README.md`       | Single ranked backlog, entries tagged bug/debt/feature/docs. **No standard**                                                                                                                                                                            | intent      | volatile           | owner, contributor           |
| `docs/plan/*.md`            | Plan notes for one entry, named after it. Disposable                                                                                                                                                                                                    | intent      | disposable         | contributor                  |
| `docs/research/*.md`        | Sourced findings about the conventions this kit cites and how agents use it, with explicit confidence levels. **No standard**                                                                                                                           | finding     | rewritten in place | contributor, consumer        |
| `docs/testing.md`           | What `tools/doc-kit-check.sh`, the hooks and the agent evals verify exactly, approximately, and deliberately not at all                                                                                                                                 | coverage    | rewritten in place | contributor                  |
| `docs/howto/*.md`           | Recurring procedures for working on this repository, such as running the agent evals. How-to in [Diátaxis](https://diataxis.fr) terms                                                                                                                   | procedure   | rewritten in place | contributor                  |
| `docs/glossary.md`          | Project vocabulary. Convention: DDD's [ubiquitous language](https://martinfowler.com/bliki/UbiquitousLanguage.html)                                                                                                                                     | vocabulary  | rewritten in place | owner, contributor, consumer |
| `docs/sources/README.md`    | External reference manifest: URLs, retrieval dates, licences, checksums (§3.7)                                                                                                                                                                          | index       | append-only        | contributor, consumer        |
| `docs/sources/`             | Cached reference originals and fetch script, beside the manifest (§3.7)                                                                                                                                                                                 | source      | append-only        | contributor                  |

## Lifecycle

| Artefact                    | Created when                                                    | Removed / closed when                                            |
| --------------------------- | --------------------------------------------------------------- | ---------------------------------------------------------------- |
| `DOC-MAP.md`                | the structure is first agreed                                   | never - revised when an artefact is added, removed or repurposed |
| `README.md`                 | project starts                                                  | never                                                            |
| `AGENTS.md`                 | agents began working in the repository                          | never                                                            |
| `docs/spec.md`              | behaviour is decided                                            | never - edited forever                                           |
| `ADOPTING.md`               | the kit is first given to someone else                          | never                                                            |
| `ADOPTING-NOTES.md`         | the procedure accumulated reasoning that was slowing it down    | never                                                            |
| `templates/*`               | an artefact earns a place in the product                        | when the artefact leaves the product                             |
| `tools/*`                   | a specification rule becomes worth checking mechanically        | when the rule it checks or the view it generates is removed      |
| `.pre-commit-hooks.yaml`    | a check was first published as a hook                           | when no check is published as a hook                             |
| `.agents/skills/*/SKILL.md` | adoptions began being driven by an agent                        | when the procedure it drives no longer exists                    |
| `docs/decisions/README.md`  | first decision is recorded                                      | never                                                            |
| `docs/decisions/*.md`       | a choice a newcomer would question                              | deprecated or deleted, with the owner's permission               |
| `CHANGELOG.md` entry        | with each change visible to adopters                            | never                                                            |
| `docs/plan/README.md` entry | idea occurs - one paragraph, no design                          | **deleted** when done, not struck through                        |
| `docs/plan/*.md`            | work on an entry needs more than its paragraph                  | with its entry, when the work lands or is dropped                |
| `docs/research/*.md`        | a cited convention is checked, or an agent eval is run          | never - confidence gets revised                                  |
| `docs/testing.md`           | something started verifying the documentation mechanically      | never                                                            |
| `docs/howto/*.md`           | a procedure recurs and needs more than one paragraph (ADR-0015) | when automated away or obsolete                                  |
| `docs/glossary.md` entry    | a term acquires a project-specific meaning                      | when the term leaves the project                                 |
| `docs/sources/README.md`    | an external standard is cited                                   | when no artefact cites it                                        |
| `docs/sources/`             | the fetch script is adopted, or a source is cached              | when no artefact cites it                                        |

## Flow

A change moves through the documents in this order:

`docs/plan/README.md` entry -> (optional `docs/plan/` note) -> **ADR** if a real choice was made ->
regenerate **`docs/decisions/README.md`** -> **`docs/spec.md`** updated in present tense ->
`templates/`, `tools/` or the skill updated if the product changed -> **`CHANGELOG.md`** line if
adopters can see it -> `docs/plan/README.md` entry **deleted**, with its note.

Most changes skip the ADR. Nothing skips the deletion.

## Rules

Each artefact holds its own format and rules - the ADR shape and status rules in
[`templates/docs/decisions/0000-template.md`](templates/docs/decisions/0000-template.md) and
`docs/spec.md` §3.1, the plan entry in `docs/plan/README.md`'s preamble - and this map does not
restate them ([ADR-0006][adr6]). What each rule prevents is in `ADOPTING-NOTES.md`.

1. **Facts have one home**, and the kind of fact tells you which: rationale -> ADR, behaviour ->
   specification, history -> changelog or commit message, intent -> plan. A table, a list of more
   than three values, or a process of three or more steps should appear once; short instructional
   copies and template/instance pairs may repeat.
2. **The specification may link to a machine-readable contract; it must never restate it.** It
   covers only what the contract cannot express: rationale, invariants, units, ownership, policy.
3. **A generated view is never hand-edited.** It carries a header naming what generates it, and
   regenerating it produces no diff. An ordered, immutable-once-applied sequence is
   changelog-shaped; the specification is the current shape.
4. **Write the least that is true.** No history or account of how you got there, in documents or
   code comments ([ADR-0012][adr12]).
5. **Code names the record, not the reverse.** A comment beside constrained code names the ADR that
   governs it. A document names code only where it must; the reference goes stale.
6. **Cite a decision record as `ADR-NNNN`**, and another repository's record by a link. A citation
   says as little about the record as it can, and is fixed in the same commit as a change to the
   record that makes it untrue.

## Deliberately not here

Absent on purpose, so that adding any of them later is a decision rather than a drift:

- **A separate technical-debt file** - see [ADR-0002][adr2].
- **`docs/quirks.md`** - in `templates/`, not earned here yet.
- **An issue tracker**, until the backlog outgrows a file - roughly 20-30 open items.
- **Community health files** - `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SECURITY.md` - which earn
  their place when outside contributions begin, not before.

## Adding a new kind of document

Write a fact down only if it will be read more than once and cannot be found by looking at the code,
configuration or layout (ADR-0021). Then check the document has a **distinct content, mutability and
audience** from everything in the artefacts table. If it shares all three with an existing document,
it is a section or a tag within that document (ADR-0002). Most proposed additions fail this test -
which is the point. Two exceptions, each marked in its purpose cell: an `**Alias**`, and a file a
tool loads into every session, `**Loaded every session**` (ADR-0020).

If it passes, add it to the layout, artefacts and lifecycle tables in the same commit. A map that
omits an artefact is worse than no map, because it is believed.

[adr2]: docs/decisions/0002-how-documentation-is-divided-into-artefacts.md
[adr5]: docs/decisions/0005-what-is-product-documentation-or-infrastructure.md
[adr12]: docs/decisions/0012-what-tense-and-how-much-is-written.md
[adr6]: docs/decisions/0006-where-rules-and-their-reasons-live.md
