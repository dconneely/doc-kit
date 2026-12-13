---
status: "accepted"
date: 2026-12-13
decision-makers: David Conneely
---

# 19. Whether any artefact is immutable

## Context and Problem Statement

The map's closed set of mutabilities included `immutable`, and every adopter's map copies that set.
No artefact in the template map or in this repository has used it since decision records became
`amendable` (ADR-0007), and `docs/spec.md` §3, which gives each mutability its ceremony, gave it
none. A value nothing uses still invites an adopter to mark an artefact with it.

## Considered Options

- Keep `immutable`, and give it a ceremony in §3.
- Drop `immutable`: no artefact is immutable.

## Decision Outcome

Chosen option: "Drop `immutable`", because every document should be correctable: a mistake is fixed
and a statement no longer true is removed, while Git's history keeps what was there.

`disposable` and `generated` stay. They often overlap, but not always: a file downloaded rather than
generated can be disposable, and a generated file is not discarded when its work lands.

### Consequences

- Good, because no adopter marks an artefact with a value that bars correcting it.
- Good, because each value left in the set has a ceremony in §3.
- Bad, because a map that used `immutable` now fails `tools/doc-kit-check.sh` until its row takes
  another value.

## Confirmation

`tools/doc-kit-check.sh map` fails a row whose mutability is `immutable`, as
`tests/doc-kit-check.test.sh` checks.
