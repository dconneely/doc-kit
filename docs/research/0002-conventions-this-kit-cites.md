# What the other cited conventions actually specify

**Confidence:** high

Checked directly against primary sources on 2026-08-20. Covers the file-and-record conventions the
kit relies on - Keep a Changelog, Nygard, adr-tools and agents.md - and the spec-driven tools
sometimes mistaken for its source. MADR is covered in
[`0001-adr-conventions.md`](0001-adr-conventions.md); Diátaxis and Standard Readme are loose
practices, not standards, and are not assessed here.

## Finding

Keep a Changelog, Nygard, adr-tools and agents.md say what the kit cites them for. **GitHub Spec Kit
produces no root-level `SPECIFICATION.md` or `PLAN.md`, and no convention prescribes the kit's
`docs/spec.md` or `docs/plan.md`.**

### Keep a Changelog - accurate

Six categories, exactly as `docs/spec.md` §3.2 prescribes: `Added` for new features, `Changed` for
changes in existing functionality, `Deprecated` for soon-to-be removed features, `Removed` for now
removed features, `Fixed` for any bug fixes, `Security` in case of vulnerabilities.

It does prescribe an `Unreleased` section - "Keep an `Unreleased` section at the top to track
upcoming changes" - and reverse-chronological order: "The latest version comes first." At a release
its entries move under a new version heading: "At release time, you can move the `Unreleased`
section changes into a new release version section." No sentence says the heading stays when empty,
but the example keeps it, empty, above the latest version.

It also states the changelog/commit-log distinction the kit relies on: "The purpose of a changelog
entry is to document the noteworthy difference, often across multiple commits, to communicate them
clearly to end users", and "Using commit log diffs as changelogs is a bad idea: they're full of
noise."

### Nygard 2011 - accurate, and his statuses were lowercase

Sections: Title, Context, Decision, Status, Consequences. Statuses: **proposed**, **accepted**,
**deprecated**, **superseded** - written lowercase in the original. ADR-0007 adopted MADR's
lowercase spelling on MADR's authority; it matches Nygard too.

### Whether an accepted record may change - the kit departs from most sources

Nygard, Fowler and AWS keep an accepted record unchanged and supersede it. Fowler (2026): "Once an
ADR is accepted, it should never be reopened or changed - instead it should be superseded." AWS's
prescriptive guidance: "When the team accepts an ADR, it becomes immutable." Joel Parker Henderson's
collection lists "Immutable" among a good record's characteristics, then reports the opposite in
practice: "In theory, immutability is ideal. In practice, mutability has worked better for our
teams." His teams insert new information into the record with a date stamp. ADR-0007 sides with
Henderson's practice but keeps no date stamps or revision notes in the record, because Git holds
what it said when; ADR-0019 extends that to every artefact.

Fowler also calls brevity "the most important thing to bear in mind": "typically a single page. If
there's supporting material, link to it."

### adr-tools - accurate

Its template heading is `# NUMBER. TITLE`, confirming ADR-0007's basis for keeping numbered
headings. The template carries a `Date:` line and the sections Status, Context, Decision,
Consequences.

### agents.md - accurate but weaker than "convention" suggests

There is **no required structure**: "AGENTS.md is just standard Markdown. Use any headings you like;
the agent simply parses the text you provide." It supports nested files - "Agents automatically read
the nearest file in the directory tree, so the closest one takes precedence" - and says nothing at
all about `CLAUDE.md` or other tool-specific files.

### GitHub Spec Kit - not the source of this kit's filenames

Spec Kit defines seven slash commands - `/speckit.constitution`, `/speckit.specify`,
`/speckit.plan`, `/speckit.tasks`, `/speckit.taskstoissues`, `/speckit.implement`,
`/speckit.converge` - and stores artefacts under `specs/` with configuration in `.specify/`. It
produces no root-level file of either name.

Its `specify -> plan -> tasks` flow resembles this kit's; the filenames it produces do not.

### Where the `docs/spec.md` / `docs/plan.md` naming actually comes from - nowhere

Neither leading spec-driven toolchain produces those filenames. Spec Kit's own `spec-driven.md`
gives the structure directly:

```text
specs/003-chat-system/
  spec.md          feature specification - user stories, acceptance criteria
  plan.md          implementation plan
  research.md      technical research
  data-model.md    schemas and entity definitions
  contracts/       API specifications and event definitions
  quickstart.md    key validation scenarios
  tasks.md         executable task list derived from the plan
```

Branches and directories are numbered `[NNN]-[description]`. Every filename is **lowercase with
hyphens**, and every one is **nested under a per-feature directory** - none at the repository root.

Kiro is the same shape, one level more hidden:

```text
.kiro/specs/user-authentication/
  requirements.md   user stories with acceptance criteria
  design.md         technical architecture, data models, interfaces
  tasks.md          ordered implementation checklist
```

`bugfix.md` replaces `requirements.md` for bugfix specs.

**Neither tool is proposing a documentation convention at all.** Both keep per-feature state in a
tool-owned directory - `.specify/`, `.kiro/` - that a tool reads and writes. Their `spec.md`
describes one feature and is spent when it ships; this kit's `docs/spec.md` describes the repository
and outlives every feature. Different artefacts sharing a word, so there was never a naming
convention here to inherit.

The genre converged during 2025 - Spec Kit, Kiro and BMAD-METHOD its flagship implementations, Sean
Grove's "The New Code" (AI Engineer World's Fair, 2025) commonly cited as its founding statement.
That timeline is the one claim here from a secondary source.

Searching more widely for any standard prescribing either filename at a fixed repository path found
none. What exists instead:

- **GitHub community health files** - the one formal root-file convention, covering
  `CODE_OF_CONDUCT`, `CONTRIBUTING`, `FUNDING`, `SECURITY`, `SUPPORT` and the issue/PR templates,
  alongside `README` and `LICENSE`. Neither `docs/spec.md` nor `docs/plan.md` appears in it.
- **`AGENTS.md`** - de-facto rather than formal, but widely adopted.
- **`ROADMAP.md`** - the nearest analogue to `docs/plan.md`, and project-specific rather than
  standardised.
- Individual projects using a `specification.md` (OpenTracing, for one), which is one project's
  choice rather than a convention.
- **IEEE 830-1998**, superseded by **ISO/IEC/IEEE 29148:2011**, which do standardise a requirements
  specification - but its _content and structure_, not what the file is called or where it sits.
  IEEE 830 is still widely referenced by name despite the supersession. Both are enterprise-scale,
  for the same reason the kit already sets aside ISO/IEC/IEEE 29119-3 for testing.

**Conclusion: this kit's `docs/spec.md` and `docs/plan.md` are its own naming, not inherited.** The
familiarity is genre resemblance, not convention.

This is a negative result from search, which is weaker than a positive one: absence of evidence
across several queries is not proof no such convention exists. It is enough that the kit asserts
none.

## Evidence

- [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/)
- [Nygard, _Documenting Architecture Decisions_, 2011][nygard]
- [`adr-tools` template][adrtools]
- [Fowler, _Architecture Decision Record_, 2026-03-24][fowler], [AWS Prescriptive Guidance, _ADR
  process_][aws-adr] and [Henderson's `architecture-decision-record` README][jph], read directly on
  2026-12-13; found through Jeff Bailey's [_What are ADRs?_][bailey-adr], a secondary survey
- [agents.md](https://agents.md)
- [github/spec-kit](https://github.com/github/spec-kit), and its [`spec-driven.md`][sdd] for the
  file tree - both read directly
- [Kiro specs documentation](https://kiro.dev/docs/specs/) for the filenames, and its
  [best practices page](https://kiro.dev/docs/specs/best-practices/) for the `.kiro/specs/` tree
- [Spec-driven development](https://en.wikipedia.org/wiki/Spec-driven_development) - for the genre's
  timeline only, which is the one claim here resting on a secondary source

[sdd]: https://raw.githubusercontent.com/github/spec-kit/main/spec-driven.md
[nygard]: https://www.cognitect.com/blog/2011/11/15/documenting-architecture-decisions
[adrtools]:
  https://raw.githubusercontent.com/npryce/adr-tools/b3279baf9be2207d1a4f4bbd608fd0b591c72aee/src/template.md
[fowler]: https://martinfowler.com/bliki/ArchitectureDecisionRecord.html
[aws-adr]:
  https://docs.aws.amazon.com/prescriptive-guidance/latest/architectural-decision-records/adr-process.html
[jph]: https://github.com/joelparkerhenderson/architecture-decision-record
[bailey-adr]: https://jeffbailey.us/blog/2026/12/04/what-are-adrs/

## Dead ends

`adr-tools`' own README does not state its filename format or status vocabulary - the README search
was inconclusive and the answer came from `src/template.md`. Checking a project's README is not the
same as checking the artefact it generates.

## Open questions

- Nothing outstanding. The genre's 2025 timeline is the one claim here still resting on a secondary
  source, and nothing in this kit depends on it.
- MADR's `consulted` and `informed` fields are permitted and not required (`docs/spec.md` §3.1), by
  choice, not by evidence.
