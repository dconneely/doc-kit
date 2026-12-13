# Specification

What a repository must look like to be conformant with this kit. It is the contract the checker
enforces, and the answer to "is this repository actually adopting the structure, or does it just
have some of the filenames?"

Requirement keywords - MUST, MUST NOT, SHOULD, SHOULD NOT, MAY - are used as defined in
[RFC 2119](https://www.rfc-editor.org/rfc/rfc2119).

Requirements describe a repository's state, and a repository satisfies them however it likes - by
review, by habit, or by hand. No repository is obliged to run a checker. `docs/testing.md` says
which requirements `tools/doc-kit-check.sh` checks, and how.

## Purpose and scope

The kit's purpose, governing model (one owner directing many agent sessions), and decision
boundaries are recorded in [ADR-0001](decisions/0001-what-the-kit-is-for-and-who-decides.md). This
specification does not restate them (§4.1).

It achieves that purpose by giving the repository one property: **every fact about the project has
exactly one place it belongs, and the kind of fact tells you which.** Everything below is machinery
for holding that property.

Three things follow, and they bound what the rest of this document is trying to achieve.

**It is for facts that cannot be derived from the code.** Why something is as it is; what is
deliberately wrong; what is out of scope; what can no longer be dated. Behaviour a reader can
establish by reading the source is better established that way - prose restating it competes with a
source of truth that cannot go stale, and loses.

**It is a write discipline before it is a reference.** Its most-asked question is "where does this
go?", at the moment something is written down. That is when sprawl is cheapest to prevent, and it is
the question agent sessions get wrong by default.

**Volume is a cost, not a measure of success.** An artefact nobody has a reason to write is one the
map should not name. A repository whose constraints fit on one page does not need this structure and
should not adopt it.

### Not in scope

This specification governs where facts live, how documents relate, and the tense and volume of what
is written. Code comments it governs for tense and routing only (ADR-0012). It says nothing about
house style or what a project ought to document. It does not cover generated API reference or
documentation sites, except to say where their outputs sit (§4). It gives no guidance to several
people deciding together: such a repository can use it, but how they agree is its own business.
Adopting it is not a claim that a repository is well documented - only that what is documented is
findable and in one place.

**It does not make documentation true.** Nothing here prevents a clause from going stale, and a
checker cannot tell. Only two things resist rot: a claim derived from something else (§4.3), and a
claim with a test behind it, as quirk entries record with `Pinned by:`. A specification clause with
neither is a claim nobody checks.

## 1. Terms

Defined in `docs/glossary.md`. The ones this document leans on hardest are **map**, **artefact**,
**adopting repository** and **documentation file**.

A **documentation file** is any Markdown file in the repository except:

- one below an archive (§5), other than the archive's own `README.md` (§5.5);
- one below the kit's `templates/` (§2.8);
- one below a top-level directory whose name starts with a dot, such as `.github/` or `.claude/` -
  configuration a tool reads - other than the agent instruction files
  `.github/copilot-instructions.md` and any `*.instructions.md` below `.github/instructions/`;
- a licence file, whose name starts with `LICENSE`, `LICENCE` or `COPYING`, in upper case;
- one that is gitignored, or whose `linguist-vendored` or `linguist-generated` git attribute is set
  - the attributes GitHub Linguist defines for third-party and generated files, conventionally set
    in `.gitattributes` (ADR-0011).

## 2. The map

2.1 A conformant repository MUST contain a map at `DOC-MAP.md` in its root.

2.2 The map names its artefacts in three places: the layout block, the artefacts table and the
lifecycle table. All three MUST name the same set.

**The artefacts table is authoritative.** Its first cell is a backticked path, one artefact per row,
so it is the only one of the three that a checker can read without inference: the layout block is an
indented tree whose entries are relative to their parent, and the lifecycle table omits paths where
an entry is per-item rather than per-file. The other two are views that must agree with it. A
trailing `/` and a trailing `/*` denote the same directory artefact.

2.3 Every artefact named in the map MUST exist at the path the map gives. This is the check that
rots first, and it SHOULD be given a mechanism - a checker, a review step, a release ritual - rather
than left to memory.

2.4 Every documentation file MUST appear in the map, either individually or under a directory
pattern the map names. This is the check that rots second.

2.5 The map, and each document copied from a template, MUST NOT retain the template's placeholder
content - an example entry, an unreplaced heading. A `0000-template.md` kept to copy from is the
exception, as is a record's `decision-makers` placeholder until the record leaves `proposed` (§3.1).
Templates carry an example rather than instructions (ADR-0006), so a surviving example is the signal
that customisation was never finished.

2.6 Paths in the map MUST be the repository's real paths. Only files a tool or a convention looks
for at the root - the map, `README.md`, `AGENTS.md` and its aliases, `CHANGELOG.md` - SHOULD sit
there; every other artefact SHOULD sit under `docs/` (ADR-0014). Product artefacts (ADR-0005) are
exempt: they sit at the root because an adopter must find them. In a monorepo the per-module
artefacts MUST sit under the module they describe, and only the map, `README.md`, `AGENTS.md` and
its aliases, `CHANGELOG.md` and the plan stay at the repository root.

An artefact `name.md` that outgrows one file becomes a directory `name/`. The file moves to
`name/README.md` as the entry point - an index or summary linking to the parts - with every link to
it fixed in the same change, and each part the map distinguishes gets its own row. A directory's
entry point, where it has one, is its `README.md`. `name.md` MUST NOT exist beside a directory
`name/` whose name matches exactly, case included (ADR-0014). The root files §2.6 names - the map,
`README.md`, `AGENTS.md` and its aliases, `CHANGELOG.md` - are exempt, since a tool or convention
looks for them at that path and they cannot move into a directory. Where this specification names
`name.md`, it means `name/README.md` once the directory exists.

2.7 A map MAY name artefacts this specification does not define. It MUST give each one a content -
the kind of fact it holds - a mutability and an audience, drawn from the sets in the
`Property values` table in `templates/DOC-MAP.md` - in an adopting repository, the table copied into
its map. The artefacts table's columns are `Artefact`, `Purpose`, `Content`, `Mutability` and
`Audience`, in that order.

The roles are defined in ADR-0002: the owner decides; a contributor changes the repository; a
consumer builds on what it publishes; an end-user uses the running product; an operator deploys and
runs it. A role covers human and agent readers both, and one written for only one kind says so after
the role - `contributor (agents)` or `contributor (humans)`; it does not limit who may read the file
(ADR-0021). Roles are separated by commas, in any order.

Two artefacts sharing all three are usually one artefact: merge them, or make one a section of the
other. A shared triple is a prompt to check, not a failure: two artefacts holding different facts of
one kind, such as two directories' `README.md` files, pass the check and keep the warning
(ADR-0020). The parts of one container, its entry point included, may share one (§2.6). Free-text
properties defeat that test - near-duplicates escape on phrasing rather than substance - which is
why all three are closed sets.

A file a tool loads into every session, such as `AGENTS.md`, is exempt from the test. Its purpose in
the map starts `**Loaded every session**.`: its cost to every session, not its content, divides it
from the rest (ADR-0020).

An **alias** is exempt: a file whose entire content points at another artefact, existing only
because a tool looks for that filename. It appears in the map, carries the properties of what it
points at, and adds nothing of its own.

2.8 A repository MAY contain uncustomised template artefacts - a repository distributing this kit
necessarily does. In a repository that has `templates/DOC-MAP.md`, files below `templates/` are
product, not documentation files (§1): §2.4, §2.5 and the citation rule in §3.1 do not apply to
them. In any other repository, `templates/` is not special. Only the root map is an instance. The
duplicate-property test (§2.7) does not apply to an artefact the map identifies as a template or
product; its row in the map is still subject to §2.2, §2.3 and the property sets in §2.7. Product
artefacts that are not copied into the adopter's repository, such as `ADOPTING.md`, remain
documentation files.

## 3. Artefacts

**How much ceremony an artefact needs follows from its mutability, not from its importance.**

- **Amendable** artefacts - decision records - need the owner, who decides every change of status
  and every deletion (§3.1). It is the only place this specification requires a decision by a
  person.
- **Rewritten-in-place** artefacts - the specification, the map, quirks, the glossary, research
  notes - need no freeze point. A wrong statement is corrected, not superseded. Where such a change
  encodes a real choice, the choice belongs in a record and is decided there; deciding it again here
  would decide one choice twice.
- **Volatile** artefacts - the plan - should be gated as little as possible. Friction at capture is
  what empties a backlog. The decision point is ranking an entry and picking it up, not filing it.
- **Disposable** artefacts - plan notes - need no ceremony, and are deleted when their work lands.
- **Generated** artefacts - the decisions index - are never edited by hand: change the source and
  regenerate.
- **Append-only** artefacts - the changelog - are gated by release, not by review.

No artefact is immutable. A mistake is corrected and a statement no longer true is removed; Git's
history keeps what was there.

The archive needs no ceremony: files enter and leave it freely, each under its provenance header
(§5).

The status, `decision-makers` and the commit that changed them are the durable record of the owner's
decision. A conversation or a forge can lose it; the tree keeps it.

### 3.1 Decision records

Records follow the [MADR](https://adr.github.io/madr/) minimal template. Filenames MUST match
`NNNN-kebab-case-title.md` with a four-digit zero-padded number, and numbers MUST be unique and
never reused. The heading MUST repeat the number. The title SHOULD name the question the record
answers rather than the answer, so that a changed answer leaves it true. See ADR-0007.

Each record MUST carry YAML front-matter with `status` and `date`. A record whose status is not
`proposed` MUST also carry `decision-makers`, naming the owner. `date` is the date of its latest
change of status. A record carries no field MADR does not define. MADR's `consulted` and `informed`
are permitted and not required.

Each record MUST carry `Context and Problem Statement`, `Considered Options` and `Decision Outcome`
sections, and SHOULD carry `Consequences` as a subsection of the last. A record MAY carry a
`Confirmation` section naming the test, check or assertion that confirms compliance with the
decision. **`Considered Options` is what makes a record a decision rather than a statement**; a
record with only one option to consider is usually a specification entry that has been misfiled.

`status` MUST be exactly one of these, lowercase:

| Value        | Meaning                                                             |
| ------------ | ------------------------------------------------------------------- |
| `proposed`   | Put to the owner, not yet decided. Binds nothing                    |
| `accepted`   | Decided by the owner, and in effect                                 |
| `rejected`   | Turned down by the owner, and kept so that it is not proposed again |
| `deprecated` | No longer applies. Links to any record that replaced it             |

These are MADR's own values. MADR's `superseded by` is not used: a replaced record is deprecated or
deleted, and links to its replacement.

**Only `accepted` records bind.** `proposed` exists so that an agent can put a decision in front of
the owner before it is decided. No reader - human or automated - may treat a `proposed` record as a
constraint.

**The owner decides every change of status.** A contributor MAY create a record as `proposed`,
copied from the template, and MAY change a `proposed` record freely. It MUST have the owner's
explicit permission, asked for first, to accept, reject, reopen, deprecate or delete a record;
general approval - "looks good", approval of other work, word that a record was agreed - is not
permission. An accepted record is the current answer to its question, and is amended in place by
reopening it. The record template, `0000-template.md`, holds the rules for each of these steps and
is their one home (ADR-0006); ADR-0007 and ADR-0001 have the reasons.

**Citations take one form.** A record is cited as `ADR-NNNN` - upper case, a hyphen, four digits -
and a bare ID MUST name a record in this repository. A record in another repository is cited by a
link to it. A change to a record, its deletion included, MUST be committed together with every
citation in the repository that it makes untrue, found by searching for the record's ID.

A repository MAY maintain a generated index of decision records at `docs/decisions/README.md`. If
present, it MUST carry a generated header naming what generates it, and regenerating it MUST produce
no diff (§4.3).

### 3.2 Changelog

The changelog MUST follow [Keep a Changelog](https://keepachangelog.com): reverse-chronological, an
`Unreleased` section at the top, and only the categories `Added`, `Changed`, `Deprecated`,
`Removed`, `Fixed`, `Security`.

Entries MUST describe effects visible outside the repository. Internal refactors MUST NOT appear.

The changelog MUST NOT be backfilled on adoption. Starting at the adoption date is correct.

### 3.3 Plan

Each entry MUST carry a type tag of `bug`, `debt`, `feature` or `docs`, and SHOULD carry an
importance and an effort. The scales are three-valued - `low`, `medium`, `high` - and mean:

- **Importance** - what it costs to keep not doing this.
- **Effort** - `low` is under a day, `medium` is under a week, `high` is anything larger or anything
  whose size is not yet known.

An entry MUST be one paragraph. Anything needing more needs an ADR or a plan note instead.

Completed entries MUST be deleted, not annotated. A plan containing entries marked done, struck
through, or moved to a "completed" section is non-conformant, because that is the specific failure
that makes a plan stop being read.

### 3.4 Research notes

Notes MUST be named and numbered as decision records are (§3.1): `NNNN-kebab-case-title.md`, with a
four-digit zero-padded number that is unique and never reused. The template is `0000-template.md`.

Each note MUST state its sources and MUST carry a confidence level of `high`, `medium` or `low`,
meaning:

- **high** - verified directly against the thing itself: the source code, the running system, a
  normative specification. Someone repeating the work would reach the same answer.
- **medium** - supported by sources that agree, but not verified directly. Plausible and unrefuted.
- **low** - inferred, reconstructed, or resting on a single unverified source. Recorded because
  losing it costs more than the risk of relying on it, which is a risk the reader now knows about.

A note MUST be rewritten in place as evidence changes, its confidence included, so that it states
the current answer.

An unsourced note is not a research note. It is either specification, if it states behaviour, or an
ADR, if it states a choice.

### 3.5 Quirks

Each entry MUST state the expected behaviour, the actual behaviour, and whether the deviation is
**deliberate** or **accepted-wrong**.

An accepted-wrong entry SHOULD name the test that asserts today's incorrect output, so the next
reader does not "fix" it, and SHOULD carry an expiry condition - what would have to change for the
entry to be removed.

### 3.6 How-to guides

A repository MAY hold recurring task-oriented procedures under `docs/howto/`.

Each guide MUST be written in the imperative mood, SHOULD state its goal, prerequisites, sequential
steps, and verification criteria, and SHOULD cite conventions and exemplars rather than duplicating
their text.

### 3.7 External sources

A repository MAY maintain external standards, whitepapers and specifications under `docs/sources/`.

The manifest at `docs/sources/README.md` indexes each source with its URL, retrieval date, licence,
redistributability status, and SHA-256 checksum. A source that is not explicitly redistributable
under its licence MUST NOT be committed to git and MUST be gitignored. Generated text or Markdown
extracts derived from cached sources MUST carry a provenance header per §4.3 naming the generator.

## 4. Single source of truth

4.1 Facts SHOULD have one home. A table, a list of more than three values, or a process of three or
more steps SHOULD appear once; where it must appear in more than one place, one copy is normative
and the others link to it. Short instructional copies and template/instance pairs MAY repeat
content; they name the source and are kept in step by review or test.

4.2 Prose MUST NOT restate a machine-readable contract. It MUST link to the contract and cover only
what the contract cannot express: rationale, invariants, units, ownership, policy.

4.3 A generated artefact MUST carry a header naming what generates it, and regenerating it MUST
produce no diff. Without this, "generated" becomes "generated once, then hand-edited", and a
partly-stale generated artefact is worse than none because it is believed.

4.4 An ordered, immutable-once-applied sequence - database migrations being the usual case - is
changelog-shaped whatever it describes, and MUST NOT be treated as specification. The specification
is the current shape.

## 5. The archive

An adopting repository MAY keep documentation it does not migrate in an archive directory,
conventionally `docs/archive/`, optionally with a `docs/archive/README.md` saying what it holds.

5.1 Files below an archive, other than its own `README.md` (§5.5), are **not** documentation files
for the purposes of §2.4. The archive itself (or its entry point) MUST appear in the map as a single
entry.

5.2 Every file in the archive MUST begin with a provenance header stating that it is not
authoritative, when it was last known to be accurate (or that this is unknown), and why it was not
migrated. A file that cannot carry text at its head satisfies this with a sibling
`<filename>.provenance.md` carrying the same header. A folder-level warning is not sufficient:
readers and tools arrive at these files directly, by search, and never see the folder.

5.3 An archived file MUST NOT be cited as a source by any artefact outside the archive. Anything in
it worth relying on MUST be migrated first, at which point it acquires a confidence level (§3.4).

5.4 The archive is for documentation kept but **not migrated**: material whose currency cannot be
established, and material that fits no artefact and is not worth rewriting now. Material that is
merely hard to read is migrated. The failure this guards against is a plausible-looking stale claim
being promoted into the specification, where the structure instructs everyone to trust it.

5.5 The archive's own `docs/archive/README.md` (§2.6) is not an archived file. It is a documentation
file like any other, and §5.2 and §5.3 do not apply to it. An archived file MUST NOT take that name.

## 6. Conformance

A repository is **structurally conformant** if it satisfies every MUST in §2 and §3 and the
generated-artefact rule in §4.3. This is the set a checker reports against; a checker may implement
only part of it, and `docs/testing.md` says what it does not check. Checking is not an obligation: a
repository that never runs one and holds the properties anyway is conformant.

A repository is **substantively conformant** if it also satisfies the remaining requirements: §4.1's
guideline, §4.2, §4.4 and §5's MUSTs. This is a review responsibility, not a mechanical check.

Partial adoption is expected and is not a failure. A repository mid-migration SHOULD be structurally
conformant at every point, because the map promising only what exists is the property that makes an
interrupted migration safe to resume.
