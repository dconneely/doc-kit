---
status: "accepted"
date: 2026-12-13
decision-makers: David Conneely
---

# 20. What an adopter does where the map's properties do not fit

## Context and Problem Statement

Adopters are meant to keep the map's wording, rules and property sets stock. Three cases force one
to customise the map or to live with a warning that nothing tells them how to answer:

1. **An `AGENTS.md` that people read as well as agents.** `docs/spec.md` §2.7 qualifies a role only
   when one kind of reader reads the file. If people read it too, it is plain `contributor`, and it
   then shares content, mutability and audience with `DOC-MAP.md` (`routing`, `rewritten in place`,
   `contributor`). `tools/doc-kit-check.sh` reports that pair on every run.
2. **A file that holds rules rather than documentation**, such as agent instructions the repository
   installs, or a `CODE_OF_CONDUCT.md`. No content value fits it.
3. **Two artefacts that share all three properties but hold different facts**, such as two
   `README.md` files describing different directories. `ADOPTING-NOTES.md` covers the case where one
   of them only points at the other, which makes it an alias. It does not cover two files that each
   say something of their own.

ADR-0002 already allows each of these answers without changing its words. It expects the content set
to grow when a new kind of fact earns an artefact, lets the map qualify a role, and makes a shared
triple a warning rather than a failure. What is missing is a stock answer in the specification and
notes, so that no adopter has to invent one.

ADR-0021 bears on the first case. If most documentation is written for agents, the map is as much
`contributor (agents)` as `AGENTS.md` is, so no audience qualifier separates the two. What does is
when each is loaded: a tool loads `AGENTS.md` into every session, and the stanza in it sends the
agent to the map only when it is about to write something down.

## Considered Options

For the `AGENTS.md` case:

- **A.** Qualify a role by the readers a file is written for, not by everyone who reads it.
- **B.** Exempt `AGENTS.md` and `DOC-MAP.md` from the duplicate test as a fixed pair.
- **C.** Leave it as it is: a permanent warning in that repository.
- **J.** Exempt from the duplicate test, as an alias is, any file a tool loads into every session,
  marked `**Loaded every session**.` at the start of its purpose, as `**Product**.` marks product.
  The template map's `AGENTS.md` row carries the mark.

For rule files:

- **D.** Add a content value, `instruction`, for text that tells its reader what to do or not do.
- **E.** Let a row the map marks as product skip the content column.
- **F.** Leave it to the adopter to choose the nearest value.

For two artefacts holding different facts:

- **G.** State in §2.7 and `ADOPTING-NOTES.md` that the warning is answered when the two hold
  different facts, and that the adopter leaves it.
- **H.** Give the map a way to mark a shared triple as checked, which silences the warning.
- **I.** Require one row with a pattern for the files, as research notes have.

## Decision Outcome

Chosen options: **J**, **D** and **G**.

- **J**, because what divides such a file from the map is its cost to every session, which a tool
  fixes along with its path, not the kind of fact it holds; an alias is exempt for the same reason.
  Every adopter has the case, so the mark belongs in the stock map. **A** stops working once the map
  is written for agents too (ADR-0021). **B** is an exemption list, which ADR-0002 avoided, and
  misses `CLAUDE.md` and other per-tool files. **C** leaves a warning that every adopter learns to
  ignore, which hides a real one.
- **D**, because a rule file holds a kind of fact that no existing value names, and a closed set
  with no value for it pushes adopters to pick a wrong one, which defeats the duplicate test. The UK
  government's guide divides its documents first by whether they set requirements people must follow
  (research note 0008). **E** breaks the rule that every row takes all three values from the closed
  sets. **F** is the present state.
- **G**, because §2.7 already calls a shared triple "a prompt to check, not a failure"; the gap is
  only that nothing says what a passed check looks like. **H** adds syntax to the map that every
  adopter copies, for a case most never meet. **I** fits files of one kind in one place, such as
  research notes, but not `README.md` files spread over a tree, which the checker cannot match with
  one pattern.

This does not settle whether a rule file belongs in the map at all when nothing outside the
repository reads it; §1 and ADR-0011 decide which files the map must name.

### Consequences

- Good, because an adopter with an agent-facing repository keeps the stock map and gets no warning.
- Good, because a rule file gets a true content value, so the duplicate test sees it.
- Bad, because the content set grows by one value, which every adopter's map copies and the checker
  must accept.
- Bad, because under **G** a warning can stay in a repository's output for good, and a person has to
  have checked it.
- Bad, because a marked file escapes the duplicate test, so a second file marked the same way is not
  compared with it.
- Neutral: none of the three changes ADR-0002's words.

## Confirmation

`tools/doc-kit-check.sh map` accepts `instruction` as a content value and passes over a row marked
`**Loaded every session**.` in the duplicate test, as `tests/doc-kit-check.test.sh` checks.
