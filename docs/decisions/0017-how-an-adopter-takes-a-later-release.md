---
status: "accepted"
date: 2026-11-30
decision-makers: David Conneely
---

# 17. How an adopter takes a later release

## Context and Problem Statement

ADR-0010 makes adoption fork-and-forget, with `CHANGELOG.md` as the whole upgrade mechanism: an
adopter reads it from the release their adoption record names and applies what they want by hand.
`ADOPTING.md` turned that into "Updating an earlier adoption", an incremental procedure: confirm the
release adopted, list the changes since, sort each difference in a copied file into a local fact to
keep or rewording to revert, and apply the rest.

Updating seven repositories, from releases between 0.11.0 and 0.13.0 to releases between 0.14.1 and
0.14.3, showed what that procedure costs. Each update raised questions the section had not answered,
and 0.14.1 to 0.14.3 each patched it:

- which tag an adoption matches, when it was copied from a commit between tags, or when its files
  are unchanged across several releases;
- whether a difference from the kit records a fact about the repository or only rewords one, and
  what to do with a stock section the adopter dropped;
- how to move from a copied checker to the hooks, and in what order, when the old local hook fails
  the new map and the new hooks fail the old one;
- what to do with citations of map rules a release renumbered.

A repository that adopted a later release from scratch would have none of these questions, and the
result should be the same documentation either way.

## Considered Options

- Update incrementally, by the procedure in `ADOPTING.md`
- Re-adopt from scratch, running the whole procedure again at the later release
- Do not take later releases: an adoption keeps the release it took

## Decision Outcome

Chosen option: "Re-adopt from scratch", because it gives one procedure, already exercised by every
first adoption, whose output for a repository that adopted before matches what a first adoption at
that release would produce.

- **The procedure is the adoption procedure.** Steps 0 to 5 run at the later release. The
  repository's existing kit artefacts, such as its map, plan, specification and decision records,
  are documentation already present, inventoried and given dispositions in Step 4 like any other.
  The template map is edited afresh in Step 2, taking the repository's facts from its current map.
- **Earlier adoption records are kept as written.** Re-adoption writes a new adoption record, at the
  next free number, naming the release taken and linking to the record it follows. When the owner
  accepts it, the earlier record is deprecated, with the owner's permission (ADR-0007), so one
  accepted record answers the question. Deprecation changes only its front matter: its body is left
  as written, and the link runs from the new record to it rather than the other way.

ADR-0010's fork-and-forget holds: nothing connects an adopter to the kit, and taking a later release
stays the adopter's choice. What changes is how it is taken.

Keeping the incremental procedure was rejected because each release can add a case it does not
cover, and its judgement calls - which tag, which difference is a fact - are ones a fresh adoption
never has to make. Refusing later releases was rejected because it leaves an adopter's checker and
templates aging silently, the cost ADR-0010 already names.

### Consequences

- Good, because there is one procedure, and fixing it fixes both first adoption and re-adoption.
- Good, because a re-adopted repository ends up as close to stock as a new adopter, which is what
  makes the next release easy to take.
- Good, because "Updating an earlier adoption" and the worksheet's update table can be deleted.
- Bad, because a re-adoption costs a full run of the procedure, even when a release changed one
  line; the inventory is quick only because the repository's documents are already sorted.
- Bad, because a repository that re-adopts often collects deprecated adoption records, one per
  release taken.
- Bad, because a deprecated adoption record does not link to the record that replaced it, as the
  specification asks of a deprecated record; the decisions index and the new record's link carry
  that instead.
- Neutral: a re-adoption may still produce no change at all, when nothing the repository uses
  changed between releases.

## Confirmation

`review`: `ADOPTING.md` has no update procedure, and a re-adoption leaves the body of every earlier
adoption record unchanged.
