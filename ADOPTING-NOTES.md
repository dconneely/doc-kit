# Adoption notes

The reasoning behind the structure, and what to do when the procedure will not settle a case by
itself. None of it is needed to apply [`ADOPTING.md`](ADOPTING.md) Steps 0-5 - come back here when a
decision resists, or when something is not working.

## Why the procedure is shaped the way it is

The reasoning behind each of `ADOPTING.md`'s four numbered consequences:

1. The template is roughly the union of what projects need; any given repository needs a subset.
   Almost nothing has to be invented.
2. A data store earns a data dictionary; a network API earns an interface definition; a deployed
   service earns a runbook.
3. The map's rules and its test for adding a document are what stops the structure decaying back
   into the mixed-content file it replaced.
4. Most proposed additions share all three properties with something that already exists, which
   usually makes them a section or a tag rather than a file. The structure works because it is small
   enough to hold in your head.

Neither guide is copied into the adopting repository. `ADOPTING.md` is spent once the structure
exists, and the customised map carries the rules needed afterwards. This file answers questions that
recur, but a copy would go stale the moment the kit changes, and its links into the kit's own
decision records would not resolve.

The plan comes first because it is the one artefact that can be written knowing nothing about the
repository, and an adoption on any repository old enough to need it gets interrupted. It also has
the structure doing real work from the first hour, and puts an honest entry in the first file.

The kit ships text and no installer, `.gitattributes` or `AGENTS.md` file (ADR-0005). A repository
probably has its own `.gitattributes` and `AGENTS.md` already, and a file that collides has to be
merged rather than copied; a documentation kit has no business holding opinions about the rest of a
repository's configuration. Verifying the structure by hand is fully conformant.

The `AGENTS.md` stanza is short because it competes with the code for an agent's context, and its
value is being at the path an agent already reads, not restating the map. Trimming it, cut derivable
content first, then reword what is left tighter, never the reverse: a shorter missing warning is
still missing.

## What the rules prevent

Each rule in the map, and in each artefact's own preamble or template, guards against one of these.
The adoption record names them as consequences, so an adopter's repository holds the reason without
this file.

- **The plan becomes a graveyard** - entries annotated "DONE" rather than deleted, until nobody can
  see what is actually open.
- **The changelog becomes a commit log** - every internal refactor listed, so users cannot find what
  affects them.
- **A decision changes behind its citations** - a record is amended, and the text citing it still
  says what it used to.
- **The specification accumulates history** - "previously X, now Y", turning reference material into
  narrative.
- **Findings evaporate** - an investigation's sources and dead ends survive only in a commit message
  or a code comment, and the next person repeats the work.
- **A research note becomes a research diary** - "found in a second pass", "this note originally
  claimed X, now corrected" - narrating how a finding was reached instead of stating what is
  currently true.
- **Text narrates** - comments and documents recount how they came to be ("previously", "after
  investigating", "fixed the bug where") instead of stating what is true, and every reader pays to
  skip it. The two failures above are this one in particular files; agents commit it everywhere by
  default.
- **Prose restates a contract** - the moment prose repeats a field list, there are two sources of
  truth and one of them is already wrong.
- **A generated view gets hand-edited** - "generated" becomes "generated once, then hand-edited",
  and a partly-stale generated artefact is worse than none because it is believed.

## Judgement calls

The decisions Steps 1 and 4 tend to force, and the reasoning that resolves them.

### A documentation file you find during inventory is already gitignored - track it, or leave it be?

Ask; do not silently pick either default. A pre-existing gitignored documentation file (a personal
working-notes convention, a habit inherited from a previous tool) is a real, recurring shape, and
both silent answers are wrong often enough to matter: force-tracking it can commit something the
author deliberately kept private or provisional, and leaving it ignored can quietly exempt a real
artefact from ever being checked against the map, since a gitignored file is not a documentation
file (§1). Vendored third-party source and generated files are a different case: mark them
`linguist-vendored` or `linguist-generated` in `.gitattributes`, and they are not documentation
either.

### Multi-module repository - one documentation structure, or one per module?

Ask; do not resolve this yourself from the shape of the build or the pre-existing docs. Whichever
way it goes, it is the repository owner's call, not a test for you to run and answer on their
behalf.

What you can usefully do is gather and present the evidence they would want when deciding: how many
modules have any consumer or audience outside this repository, versus being internal-only
dependencies of one product; whether the existing documentation already lives entirely under one
module, or is already split; what each "other module" currently has beyond a bare `README.md`. State
what you found plainly. Do not characterise it as "this looks like one product" or "these are
peers" - that framing is already halfway to answering the question for them, which is theirs to do.

The trap is letting that same evidence quietly become the decision instead of staying evidence - a
repository can easily have organically drifted into a documentation shape nobody chose, and
inheriting that drift silently is exactly the failure this kit exists to stop. As a rough prior,
repository-wide is right more often than not, and a per-module structure is worth taking seriously
often enough that it should never be dismissed out of hand - but that prior is context to hand the
person deciding, not a rule for you to apply in their place.

This is a decision a newcomer could reasonably question, which is the test for whether it earns a
record - it often will. Once made, write it up as an ADR rather than letting it live only in how
`DOC-MAP.md` ended up shaped.

### Should something flag a docs/plan/*.md file with no matching docs/plan/README.md entry?

No. The rule is `docs/plan/README.md` entry -> optional `docs/plan/` note, but nothing enforces that
order, and a mechanical check here would fight the same "no standard" call that keeps this directory
otherwise unchecked - a plan note is ad hoc by design, not a second artefact with its own
conformance rules.

If you find one by hand - during Step 4, or an ordinary read of the plan - there are two cases, not
one: the entry was deleted without deleting its note (delete the note too, or restore the entry if
the work isn't actually done), or the note was written first, before its entry (add the missing
entry rather than deleting a note that describes real work).

### Do we need a technical-debt file?

No. Debt is a **type tag within the single ranked plan**, alongside `bug`, `feature` and `docs`.

The worry behind the request - that features drown debt - is real, and the answer is ranking it
higher, not filing it elsewhere. Splitting by _category_ where the structure splits on content,
mutability and audience is what makes such files drift apart and go stale; the argument is
[ADR-0002](docs/decisions/0002-how-documentation-is-divided-into-artefacts.md), and it generalises
to most proposed additions.

### Where do schemas, API definitions and other formal contracts go?

Into the **specification**. They pass the same three tests as prose reference material - behaviour,
rewritten in place, audience of users and implementers - and being machine-checked makes them
_better_ specification, not something lesser.

Applying those tests reclassifies more than it adds: a conformance target is specification while its
known gaps are quirks; a runbook is a procedure for a different audience at a different moment; a
threat model is an assessment whose conclusions become records and whose findings become plan
entries. See [ADR-0002](docs/decisions/0002-how-documentation-is-divided-into-artefacts.md).

### The specification is a tree now - where exactly?

`docs/spec/`, once there are **two or more members** - don't force the subdirectory on a single-file
specification pre-emptively, there is nothing to group yet. `docs/spec.md` then moves to
`docs/spec/README.md` and becomes the index; fix every link to it, the `AGENTS.md` stanza and the
map included, in the same commit. Each member still keeps its own row in the artefacts table.
Members split by topic or size, so they may share content, mutability and audience, as the parts of
one container may (`docs/spec.md` §2.7).

Once there's more than one member, give the index a routing table of its own - the same kind of
thing `DOC-MAP.md`'s "Where does it go?" is, scoped to the members and keyed on what each covers.
"Which member does this fact go in" is the same problem one level down; the top-level map existing
doesn't answer it for you.

Nest it normally in the layout diagram:

```text
docs/
  spec/
    README.md
    language.md
    architecture.md
  quirks.md
  decisions/*.md
```

The checker's layout parser follows genuine nesting to any depth. The one thing it still needs: a
line that introduces a directory _for what's indented under it_ must be bare - nothing else on that
line. A directory named with trailing description text (`templates/   product - ...`) is read as a
leaf representing the whole directory as one artefact instead, which is also a real, useful shape -
just a different one from a container with children.

### A second README (or spec member) shares content, mutability and audience with one that exists?

Neither merge nor invent a fake distinction - if it has to exist at that path for someone to find
it, it's an **alias**. A module `README.md` and the root one are both
orientation/rewritten-in-place/ anyone, which would normally mean merging them
(`templates/DOC-MAP.md` "Adding a new kind of document"), but a module `README.md` exists so a
newcomer working there finds orientation without first navigating to the root. Mark it `**Alias**`
in the artefacts table, give it no content of its own, and let it inherit the properties of what it
points to - the same applies to a specification member repeated per module, or any file some tool
looks for by exact name. See `templates/DOC-MAP.md`'s "Adding a new kind of document" for the shape,
and resist the temptation to word the audience column differently just to dodge the
duplicate-properties check - that hides the fact that the file has nothing of its own to say.

If each file holds facts of its own - two directories' `README.md` files, each describing its
directory - neither is an alias, and they are not one artefact either: they hold different facts of
one kind. Give each its row with the true properties and leave the warning (ADR-0020). It records a
check made, not a fault.

The same warning between `AGENTS.md` and the map, or between `AGENTS.md` and a `CLAUDE.md` with
content of its own, means a row lacks its mark. A file a tool loads into every session starts its
purpose with `**Loaded every session**.`, which exempts it from the check (ADR-0020).

### A file holds rules rather than documentation?

Agent instructions the repository installs, a `CODE_OF_CONDUCT.md`, a policy: text that tells its
reader what to do or not do takes the content value `instruction` (ADR-0020). Whether it needs a row
at all is the map's ordinary question (`docs/spec.md` §1).

### How far do I trust each convention?

Only two entries deserve the word "standard":

- **[Keep a Changelog](https://keepachangelog.com)** - widely adopted, with tooling, and pairs with
  [SemVer](https://semver.org) and [Conventional Commits](https://www.conventionalcommits.org).
- **ADRs** - Nygard 2011, with [adr.github.io](https://adr.github.io), the
  [MADR](https://adr.github.io/madr/) template and [adr-tools](https://github.com/npryce/adr-tools).
  This kit follows MADR's **minimal** template; see
  [ADR-0007](docs/decisions/0007-how-a-decision-record-is-decided-and-changed.md) for why that one.

Both have been checked against their sources. Leave them alone: their value is that other people and
tools already recognise them.

**The rest are this kit's own names. Use them.** No standard prescribes `docs/spec.md` or
`docs/plan/README.md` - the spec-driven tools that look like precedent keep per-feature files in
their own directories instead - and the kit does not pretend otherwise. It is the opinion.
Consistency across adopters is the same thing that makes Keep a Changelog worth deferring to, and it
is worth having here for the same reason.

One exception: if your repository already has an established equivalent, keep yours. Churning
filenames breaks links from issues, wikis and bookmarks, and that cost is real where the naming
difference is cosmetic. Record whichever you use in the map.

`ROADMAP.md` is not such an equivalent, and is the one substitution to refuse outright: it promises
users a dated roadmap rather than the team a ranked backlog, and the file drifts towards what its
name advertises.

[Research note 0002](docs/research/0002-conventions-this-kit-cites.md) has the sources.

### Which optional artefacts are worth it?

Ranked by payoff per line written, not by how large a gap they fill. All four stay optional - plenty
of repositories genuinely need none of them - but if you are adopting more than the core five, this
is the order to do it in.

1. **A deviation register (`docs/quirks.md`)** - answers "is this a bug or a decision?" for anyone
   comparing behaviour against a reference. Extend it to _accepted-wrong_ behaviour: a known defect
   with a test asserting today's incorrect output is a quirk with an expiry date, and recording it
   stops the next person "fixing" the test. It is first because it is the only artefact here that
   says **do not change this**, and because the reader most likely to need telling is a coding
   agent, which will otherwise read deliberate strangeness as a defect and correct it.
2. **`docs/glossary.md`** - cheap, and worth it as soon as the domain has terms that mean something
   specific here, or ordinary words used precisely. Cheap to write, greppable, and it heads off the
   misreadings that are hardest to spot in review.
3. **`docs/testing.md`** - what is verified exactly versus approximately, and what is deliberately
   not covered, which otherwise lives only in test comments. The last of those is the part that
   earns the file: without it, an uncovered area is indistinguishable from an oversight, and someone
   - or something - will eventually "fix" it.
4. **`docs/research/`** - usually the largest gap, but conditional rather than general. Any project
   that reverse-engineers, targets a reference implementation, or reconciles contradictory sources
   accumulates findings with nowhere to live, and they end up scattered across a backlog entry, a
   code comment and a test comment. **If yours is such a project, move this to first** - the ranking
   above assumes it is not.

Skip until earned: `CONTRIBUTING.md` / `CODE_OF_CONDUCT.md` / `SECURITY.md` (these earn their place
when people other than the owner contribute regularly) and plan notes (overhead exceeds value below
~20 open items). A release procedure or a runbook is a how-to, not a file of its own such as
`RELEASING.md`.

## Troubleshooting

Where people actually get stuck, and what the difficulty usually means.

**"I cannot decide which file this belongs in."** Usually the sentence contains two facts. Split it
and file each half; that resolves most cases. If one fragment still resists, ask what would make it
_wrong_: a wrong statement about behaviour is a specification defect, a wrong statement about
reasoning is an ADR to reopen, a wrong statement about what happened is a changelog error. Whichever
question stings, that is the home.

**"This looks like both an ADR and a research note."** Did you _choose_ something, or _learn_
something? A choice has alternatives that were rejected - an ADR. A finding is a fact about the
world that would be true whoever discovered it - research. An investigation that led to a decision
produces both: the finding, and an ADR that cites it. That is not duplication, because they answer
different questions and decay differently.

**"Everything seems to belong in the specification."** That is usually correct and not a problem.
The specification is a set, and most of what a project knows about itself is behaviour. Grow it into
a tree with an index rather than inventing categories. Pull something out only when its content,
mutability _and_ audience genuinely differ.

**"The README and the specification overlap."** The README orients and links; the specification
defines and constrains. A useful test: if the sentence would survive a complete reimplementation, it
is probably README. If it would have to be obeyed by that reimplementation, it is specification.

**"I have a document I cannot classify at all."** Two likely cases. It is a disposable working note,
in which case it is a plan note and can be deleted when the work lands. Or it is two documents
sharing a filename - try splitting it by content before trying to classify it whole.

**"The plan has grown to dozens of items and ranking has stopped meaning anything."** You are past
the ceiling a file-based backlog was ever meant to serve. Move it to an issue tracker and leave a
pointer in `docs/plan/README.md`. This is a success condition, not a failure.

**"Deleting completed plan entries feels like erasing our engineering history."** It isn't; it just
leaves it where it belongs. Version control (`git log`) natively preserves the complete, accurate
history of what was done and why. Annotating a plan with "DONE" or maintaining an internal changelog
just creates a redundant prose log that competes with git and eventually rots.

**"Nobody updates the changelog."** Make the entry part of the change it describes: the map's flow
and the `AGENTS.md` stanza ask for a line under `## [Unreleased]` with each user-visible change, and
in the kit's evals some models left the changelog out until the stanza asked. If you would rather
generate it from Conventional Commits, change the flow and the stanza to say so.

**"The map has drifted from reality."** Only two checks actually rot: every artefact named in the
map exists, and every documentation file appears in the map. Wire those into review, or into a CI
check over filenames, rather than relying on anyone remembering. The rest of the map changes rarely
enough to look after itself.

**"I want to add a new file and it genuinely seems necessary."** Apply the three-property test
honestly. Technical debt and machine-readable contracts both look like obvious new categories, and
both belong somewhere that already exists (ADR-0002). If it passes, add it to the layout block and
both tables in the map in the same commit.

**"Do documentation changes need approving?"** Only a change of a decision record's status, or its
deletion; the record template has the rules. Everything else is rewritten in place or deleted
freely. Resist adding ceremony to the plan in particular; friction at capture is what empties a
backlog.

**"There is an ADR I now think was wrong."** Ask the owner to reopen it, and amend it in place - a
record is the current answer to its question. Keep the option it used to choose under
`Considered Options`, with the reason it lost, so that nobody proposes it again.

**"This feels like a large migration and I keep not starting it."** It is not all-or-nothing. Steps
1-3 - write the map, create the files it promises - are worth doing on their own and take an
afternoon. Step 4 can then proceed one artefact at a time, indefinitely. An honest map over a
partly-migrated repository is already better than no map.
