# What sources say about writing documentation for agents to read

**Confidence:** medium

Read directly on 2026-12-13. One source is a reference written for coding agents; the rest are
vendors' and practitioners' guides to documentation that agents retrieve from a website. None
reports a measurement that can be checked.

## Finding

The sources agree on four things the kit already does, and give two it does not yet state:

- **Always-loaded text costs every session.** Matt Pocock's `writing-for-agents` reference names
  this **context load**: "an `AGENTS.md` line, a skill description, anything sitting in context
  every turn, spending tokens and attention whether or not it fires". Material behind a pointer
  "costs only the pointer's own line until it fires", and "Anything that applies in one session out
  of ten costs context load in the other nine". This is what divides `AGENTS.md` from the map
  (ADR-0020, option J) and why ADR-0021 divides documentation to save context.
- **Disclose by branch.** Pocock's test for what to move behind a pointer: "inline what every branch
  needs, and push behind a pointer what only some branches reach". It is the rule ADR-0021 states as
  "divide to save context", made operational: the stanza holds what every session needs, the map
  what a session filing a fact needs, a how-to guide what one task needs.
- **One source per fact, and duplication is a defect.** Pocock: "Duplication is the most reliable
  sign a document was never tested". Author-it, writing about agents that retrieve and act: "one
  authoritative version of each fact", with unapproved content never published to the agent. That is
  the map's single source of truth and the decision records' `proposed` and `accepted`.
- **One name for each thing.** LogRocket: "Use one canonical term for each resource and field",
  since "agents may treat them as separate concepts"; Docent says the same. The kit's glossary does
  this.

The two it does not state:

- **Write down only what an agent cannot find by looking.** Pocock treats the environment - config
  files, scripts, the directory layout, `--help` output - as a source of truth, and a document that
  restates it as "a cache ... earning its load only when the lookup is expensive. Cache what the
  agent cannot find by looking: the unwritten convention, the reason behind a choice, the gotcha no
  config confesses." This sharpens ADR-0021's "read more than once": a fact worth writing is one an
  agent needs repeatedly and cannot derive. The kit's quirks, decision records and research notes
  hold exactly those kinds of fact.
- **Test a line by deleting it.** Pocock's **no-op test**: delete the line and see whether the
  agent's behaviour changes, settling disagreement "by running the document, not by debate".
  Research note 0011 applied that test to two stanza lines; the kit has no general rule that text an
  agent acts on is tested this way.

One source disagrees with a kit convention. Pocock warns that "steering by prohibition drags the
forbidden behaviour into context and makes it _more_ available", and keeps a prohibition only "as a
hard guardrail you cannot phrase positively", paired with the positive target. The stanza states
several rules as prohibitions - "**Never "fix" these.**", "Never cite what it holds.", "don't mark
them done" - and `AGENTS.md` keeps hazards bold and isolated. Each of those is a guardrail in
Pocock's sense; whether a positive phrasing would do better is untested here.

## Evidence

- [Matt Pocock, `writing-for-agents` `SKILL.md`][pocock-skill], MIT-licensed, at commit `3216582` of
  2026-08-19, and its [summary page on AI Hero][pocock-page], updated 2026-08-24: the primary source
  for context load, pointers, disclosure by branch, the environment as a cache, the no-op test and
  negation. It is a reference written for agents to follow, not a study; it reports no measurement
  and says "There is no automated eval".
- [Cloudflare, _Docs for agents_][cloudflare]: serves every page as Markdown because "Markdown's
  explicit structure has less overhead than HTML tags, which reduces wasted tokens", reports a
  page's estimated token count in a response header "for context window planning", and scopes its
  `llms.txt` index per product so an agent loads only the product it needs. A first-party account of
  how one documentation site serves agents.
- [Frank Joseph, _How to write agent-friendly API documentation_][logrocket], on LogRocket's blog:
  "Human-focused documentation is optimized for learning and exploration. Agent-focused
  documentation is optimized for retrieval and execution." Recommends one canonical term per
  concept, a glossary, and descriptions that state when not to use an endpoint. About published API
  documentation, not a repository's.
- [Jamie Simmonds, _How to write documentation AI agents can use_][authorit], Author-it, 2026-06-23:
  a vendor's guide for agents that retrieve through RAG. Requires self-contained units, one
  authoritative version of each fact, and only approved, current content visible to the agent.

Docent's templates, which also call for consistent terms, are in research note 0008.

## Dead ends

Three pages read on the same day add nothing usable. Document360's _Documentation for humans and AI
agents_ says agents have an "unlimited attention span", which contradicts every other source's
concern with context, and promotes a data format. Alation's _How to write AI-ready documentation_
treats people and agents as "two equally important audiences" and recommends metadata, without
evidence. Docsie's glossary entry on documentation architecture reports outcome figures with no
source.

## Open questions

- Whether a positively phrased stanza rule is followed more reliably than its prohibition. An eval
  pair like research note 0011's, one arm per phrasing, would settle it for the models tried.
- Whether "cannot find by looking" belongs in the template map's test for adding a document beside
  "read more than once" (ADR-0021).

[pocock-skill]:
  https://github.com/mattpocock/skills/blob/321658273cb1d20b76026717d027d505790106d4/skills/productivity/writing-for-agents/SKILL.md
[pocock-page]: https://www.aihero.dev/skills-writing-for-agents
[cloudflare]: https://developers.cloudflare.com/docs-for-agents/
[logrocket]: https://blog.logrocket.com/how-write-agent-friendly-api-documentation/
[authorit]: https://www.author-it.com/resources/documentation-for-ai-agents
