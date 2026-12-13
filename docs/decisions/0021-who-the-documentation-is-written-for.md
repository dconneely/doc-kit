---
status: "accepted"
date: 2026-12-13
decision-makers: David Conneely
---

# 21. Who the documentation is written for

## Context and Problem Statement

The documentation frameworks the kit has been compared with - Diátaxis, Information Mapping, DITA,
Atlassian's guides - write for human readers, and divide documentation by what a person needs from
it (research note 0008). In a repository that adopts the kit, most reading is done by coding agents.
Each session starts with no memory of the last, reads what it needs to do its task, and pays for
everything it loads in context, which it then cannot spend on the code. People mostly read the
`README.md`, sometimes the specification, and contribute to the plan. Sources on writing for agents
call the cost of always-loaded text "context load", and move what only some tasks need behind a
pointer (research note 0012).

The kit already acts on this in places: repeated agent sessions are the signal to adopt
(`ADOPTING.md` Step 0), the `AGENTS.md` stanza and the template map have word budgets, and text an
agent acts on is cut hardest. Nothing states it as the principle the rest follows from, so each case
is argued afresh.

## Considered Options

- Write for people first, as the frameworks do, and let agents read what people read.
- Write for both equally, with no primary reader.
- Write for agents first: they are the primary readers of most documentation, a fact is written down
  only if it will be read more than once and cannot be found by looking, and documentation is
  divided so that a session loads as little as its task needs.

## Decision Outcome

Chosen option: **write for agents first**, because they do most of the reading, they read every time
a task needs a fact rather than once, and what they load has a cost in every session.

Three consequences for the kit's rules:

- **A fact is written down only if it will be read more than once and an agent cannot find it by
  looking.** A document nobody reads serves no purpose, and an agent that finds it must still decide
  whether to trust it. A fact the code, configuration, scripts or directory layout already show is a
  copy that goes stale; what is worth writing is the unwritten convention, the reason behind a
  choice, and the hazard nothing else reveals (research note 0012). This is the first question when
  adding a document, before the duplicate-property test.
- **Documentation is divided to save context and distraction.** What every session loads is kept
  smallest; what a task reads is kept to the facts that task needs, so an agent can stop reading
  early; what is rarely read may be longer.
- **None of this is absolute.** Anyone may read any file. A person or an agent may change or delete
  any file, an agent sometimes only with the owner's permission (ADR-0001). An audience qualifier
  such as `(agents)` records who a file is written for, not who may read it.

This does not settle whether how often a file is loaded becomes a property in the map. ADR-0002 has
three, and adding a fourth would reopen it; ADR-0020 proposes the narrower answer for the one case
known to need it.

### Consequences

- Good, because a choice between a shorter and a fuller document has a stated tie-breaker: the cost
  to the agent sessions that load it.
- Good, because documentation nobody will read again, or that restates what an agent can look up, is
  not written, and the test says why.
- Bad, because text written for agents can read as terse to a person meeting it for the first time;
  `README.md` and the specification, which people read, still have to serve them.
- Neutral: the frameworks in research note 0008 remain useful for how a single document is written,
  and less so for how documentation is divided.

## Confirmation

The template map's test for adding a document asks first whether it will be read more than once and
whether an agent could find it by looking, and `tests/doc-kit-word-budget.sh` bounds the text every
agent session loads.
