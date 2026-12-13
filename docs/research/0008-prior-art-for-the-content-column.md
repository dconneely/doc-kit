# Prior art for the content column, and what Diátaxis covers

**Confidence:** medium

Checked on 2026-11-27 against the primary sources for Diátaxis, the Divio documentation system, DITA
1.3, Every Page Is Page One and the Good Docs Project. Information Mapping's information types rest
on secondary accounts that do not cite Horn, and minimalism's principles on a weak source; the open
questions say what would settle each.

## Finding

No framework read here types documentation by the kind of fact it holds and how that fact ages.
Those that type it at all type it by its purpose for the reader, by its subject, or by whether it
binds the reader. The map's `Content` column, with `Mutability` beside it, has no direct precedent.
Information Mapping is the nearest: it divides material into units that each have one purpose and
gives each unit a type. None of the six types reported for it is bound to time, so it has nothing
like the kit's `history` or `intent`.

### Diátaxis

Diátaxis divides documentation into four types along two axes, action or cognition and acquisition
or application: tutorials serve learning, how-to guides goals, reference information, and
explanation understanding. Its compass asks the two axis questions to place a piece of text. It
claims "four and only four types", because "There is simply no other territory to cover".

Its stated context is narrower than that claim reads. The colophon says the "original context... was
limited to software product documentation". The home page says it covers content, style and
architecture, but none of the pages read mentions changelogs, decision records or plans. The kit's
content values map onto it only in part: `procedure` is a how-to guide, `behaviour` is reference,
and `rationale` overlaps explanation. `intent`, `history`, `routing`, `index`, `coverage`,
`deviation`, `finding`, `source` and `template` describe how a project maintains its own knowledge,
which is outside that context.

Diátaxis does not make the four types a layout. "Getting started with Diátaxis does not require you
to think about dividing up your documentation into four sections": it "changes the structure of your
documentation from the inside", and the top-level structure forms as material moves. It treats
change over time as improving the whole: "documentation is also never finished", and it recommends
"small, responsive iterations from which overall patterns emerge"; its quality page adds that each
release means checking the work again. It does not separate facts by how they age, and the kit
prescribes its files from the start, customised by deleting.

Diátaxis therefore supports the kit's how-to guides, and the template map's exclusion of tutorials,
but not its split of the rest. Its reason for dividing documentation is that readers have four
different needs; the kit's is that a file whose facts age differently decays. ADR-0005 already
rejects Diátaxis for its question on this ground: it "classifies documentation by what a reader
needs".

On how-to guides it agrees with the how-to template: they are "goal-oriented", carry "no digression,
explanation, teaching", and link to explanation "if they're important".

### The Divio documentation system

The Divio page is an earlier presentation of the same system by the same author, Daniele Procida,
written while he worked at Divio between 2014 and 2021. He says of it that "there are several
aspects that I now think I got wrong". It has the same four types. Its how-to page already calls
guides "wholly goal-oriented", so goal-orientation is not a later change; both versions also frame a
guide as working through a problem. The Divio pages carry no pointer to Diátaxis and no update date.
Diátaxis asks to be cited as diataxis.fr.

### Information Mapping

Robert E. Horn developed Information Mapping, a structured-writing method, from 1969. Its vendor
describes three components: units of information that each have one purpose, research-based
principles, and information types that categorise material by its purpose for the audience. Its six
types - procedure, process, principle, concept, structure and fact - are listed by Tom Johnson, who
takes them from Iva Cheung's introduction to the method, and by the Substack field guide; neither
cites Horn. Typing at the level of a unit, by kind of information, is the closest any source comes
to the `Content` column.

### DITA

DITA 1.3 is an OASIS Standard, current as Errata 02 of 19 June 2018. Every topic type specialises
the base topic type, `<topic>`; concept, task and reference are specialisations outside the base
edition, and the standard calls the set of information types "unbounded". A DITA map aggregates
topics into a deliverable, lists its contents, defines its navigation, and records relationships
between topics. The kit's map instead says which file a fact belongs in and the rules for writing
there: the two share a name and nothing else.

### Every Page Is Page One

Mark Baker's book, from XML Press, holds that readers "arrive at your pages", not at a site, so each
topic must "establish its context". His characteristics of such a topic are that it is
self-contained, has a specific and limited purpose, conforms to a type, establishes its context,
assumes the reader is qualified, stays on one level and links richly. An agent session is that
reader. Self-containment pulls against the map's rule that facts have one home; the kit settles it
by letting short instructional copies repeat and linking for the rest.

### Minimalism

John M. Carroll's _The Nurnberg Funnel_ (MIT Press, 1990) argues for short, action-oriented
instruction that treats an error as something to learn from. That supports the how-to template's
leaving out explanation. Carroll's own list of principles was not checked.

### The Good Docs Project

The Good Docs Project publishes 25 templates under MIT-0, among them README, how-to, tutorial,
concept, reference, troubleshooting, release notes, changelog and glossary. It has no decision
record, plan, specification or map, and nothing that says which template a fact belongs in. None of
the pages read mentions Diátaxis; Johnson describes it as supplying templates for each type where
Diátaxis supplies the architecture.

### Secondary accounts

Tom Johnson (2023) found the four-way split "overly opinionated and arbitrary" at first, and reports
that Procida told him it is not meant to impose four rigid categories. He expects chatbots to make
the arrangement of help content matter less, while the source "still needs to be well-structured". A
field guide on the Substack _The Way We Write Now_ recommends Diátaxis as the first sort, with the
others filling what it leaves out, and does not mention agents.

GitBook's guide to information architecture, a vendor page with no author or calendar date, calls
Diátaxis "the most popular and well-known framework" and offers it as a starting point, adding that
"the dividing lines between the different categories aren't always clear". It lets the product and
its users decide the sections, lists a changelog and an FAQ among the usual types, and says to
cross-reference rather than explain a concept on several pages. It is the one source here that
writes for machine readers: it recommends descriptive headings, short sections, consistent terms, an
`llms.txt` and a Markdown copy of each page.

Jeff Bailey's _Fundamentals of technical writing_ (2025) follows Diátaxis and advises: "Technical
writers often try to write for everyone, but it's better to focus on one primary audience and target
them directly", as ADR-0021 proposes with agents as that audience. It also says to "omit details
that are prone to change, such as version numbers, file paths, or configurations", which the kit
cannot follow: the map's job is to name real paths. His _A list of writing frameworks_ is a useful
index of further sources, though most of the frameworks it lists are for essays, persuasion and
teaching rather than documentation.

None of these accounts discusses documentation that changes over time beyond a changelog.

### Atlassian's guides

Atlassian's undated guides to documentation are written for teams of human readers and promote
Confluence. They type documentation by subject - project, how-to, technical - or, for a product, by
reader: user, technical, process and reference documentation. Neither typing separates facts by how
they age. Four points bear on the kit:

- **Where a fact goes.** The single-source-of-truth guide blames duplicated and out-of-date
  documents on teams that "haven't set a clear definition of what information to store where", and
  says to audit for duplicate or conflicting information and consolidate it. That is the job of the
  map, done once per repository rather than by audit. Its single source is a place; the kit's is one
  home per fact.
- **What is worth writing.** How-to documentation covers "anything that your team members do
  repeatedly", and an SOP starts from "a repeatable, high-impact process". The process guide says to
  "Weed out extraneous information", and the SOP guide names as a common mistake "too much
  background and not enough instructions". These agree with the how-to template and with cutting
  hardest the text an agent acts on.
- **Testing a document.** "A strong test is to ask someone to complete the process using only the
  SOP", preferably someone new to it. The kit's agent evaluations apply the same test, with agent
  sessions as the readers.
- **Keeping it current.** Every guide gives each document an owner and a scheduled review, and the
  product guide says to "Periodically archive outdated information". The kit has no review cycle:
  rules applied at each change keep documents current, a statement no longer true is deleted, and
  the archive holds only material kept without being migrated. The design-document guide puts
  "design decisions and trade-offs" inside the design document, where the kit gives each choice a
  record.

### The UK government's guide to governance and management frameworks

The Cabinet Office's guide (2021, republished in HTML in 2024) organises the documents that help
people meet a government functional standard. Its first division is whether a document binds: "Use
management policies, subject specific standards, processes and professional standards for documents
where you know you are setting requirements that people need to follow", and codes of practice,
handbooks, guides, tools and techniques for "additional information, explanations, and supporting
examples". Guidance "should never be the sole vehicle for requirements". That supports giving text
that tells its reader what to do a content value of its own (ADR-0020).

Three more of its rules match the kit's:

- **No mixed documents.** "Where possible, mixing product types should be avoided, to make it easier
  to keep the component parts of the collection up to date": a process is not hidden within a guide,
  which refers out to it instead.
- **No restatement.** Guidance uses "the same language as the functional standard where the intent
  is the same (try not to paraphrase, as that introduces ambiguity)".
- **Less of it.** It aims to "simplify and reduce the volume of requirements and guidance", reviews
  each document to check it is "up to date and still needed", and withdraws it if not. Like
  Atlassian, it reviews on a schedule rather than at each change.

### Docent's documentation templates

Docent, a vendor of AI documentation tooling, publishes twelve templates typed by "reader intent" -
how-to, concept, troubleshooting, reference and so on - and is the second source here that writes
for machine readers, though its readers are retrieval systems and answer engines rather than coding
agents. Its figures are unsourced. Three points agree with the kit: choose a template "for the
content type, not the topic"; a need that maps to no one template "usually means the article should
be split into two articles"; and inconsistent terms across articles lower the readers' confidence in
both, so keep a controlled vocabulary. Its further rule, that each article opens with a paragraph
answering its title's question on its own, suits a reader that extracts one passage.

## Evidence

- [Diátaxis][diataxis]: the [home page][diataxis], [foundations][foundations], [compass][compass],
  [how-to guides][dx-howto], [explanation][dx-explanation], [map][dx-map], [guide to work][dx-work],
  [quality][dx-quality] and [colophon][colophon] pages, read directly.
- [The Divio documentation system][divio] and its [how-to guides page][divio-howto], read directly.
- [DITA 1.3 Part 0, overview][dita0], and from [Part 1, base edition][dita1], the [information
  typing][dita-typing] and [purpose of maps][dita-maps] pages, read directly.
- [Information Mapping methodology][im], the vendor's description, and [Robert E. Horn][horn] on
  Wikipedia for the dates.
- [Every Page Is Page One][eppo], the author's static archive of the book's chapter headings.
- [Minimalism (technical communication)][minimalism] on Wikipedia, which carries banners for essay
  style and missing citations.
- [The Good Docs Project templates][tgdp] and its [repository][tgdp-repo] for the licence.
- [Tom Johnson, "What is Diátaxis and should you be using it with your documentation?"][johnson],
  2023-10-18: secondary. Its list of Information Mapping's six types comes from Iva Cheung's post
  "Introduction to Information Mapping", which was not read.
- ["Documentation frameworks: a field guide"][arrants], _The Way We Write Now_: secondary, the
  survey that pointed to the sources above.
- [GitBook, "How to structure technical documentation: information architecture best
  practices"][gitbook]: secondary, and a vendor's guide.
- Jeff Bailey, ["Fundamentals of technical writing"][bailey-tw], 2025-10-12, and ["A list of writing
  frameworks"][bailey-list], updated 2026-09-25: secondary.
- Atlassian's guides to [documentation standards][atl-standards], [standard operating
  procedures][atl-sop], [process documentation][atl-process], [a single source of truth][atl-ssot],
  [product documentation][atl-product] and [software design documents][atl-design], read directly on
  2026-12-13: a vendor's guides, undated.
- [Cabinet Office, "Guide to governance and management frameworks"][govuk], published on GOV.UK on
  2024-09-30, read directly on 2026-12-13.
- [Docent, "Documentation templates: 12 ready-to-use frameworks"][docent], updated 2026-04-12, read
  directly on 2026-12-13: a vendor's guide.

Where the sources disagree on how many types there are - Diátaxis four, Information Mapping six,
DITA unbounded - the disagreement is about what each types: reader needs, units of information, and
XML topics. Nothing here needs it resolved.

## Dead ends

Diátaxis has no page at `/complex-hierarchies/`; what it says about structure is on its map and
guide-to-work pages. Wikipedia has no article at `Information_mapping`, and the vendor's public
pages name the information types without listing them. The minimalism article on Wikipedia has no
list of principles.

The belief that Divio called how-to guides "problem-oriented" and Diátaxis changed that to
"goal-oriented" is false: both say goal-oriented.

## Open questions

- Horn's six information types, from Horn's own work rather than accounts that do not cite it.
- Carroll's principles of minimalism, from _The Nurnberg Funnel_ or _Minimalism Beyond the Nurnberg
  Funnel_.
- Whether the Good Docs Project's own documentation says its templates follow Diátaxis.

[diataxis]: https://diataxis.fr/
[foundations]: https://diataxis.fr/foundations/
[compass]: https://diataxis.fr/compass/
[dx-howto]: https://diataxis.fr/how-to-guides/
[dx-explanation]: https://diataxis.fr/explanation/
[dx-map]: https://diataxis.fr/map/
[dx-work]: https://diataxis.fr/how-to-use-diataxis/
[dx-quality]: https://diataxis.fr/quality/
[colophon]: https://diataxis.fr/colophon/
[divio]: https://docs.divio.com/documentation-system/
[divio-howto]: https://docs.divio.com/documentation-system/how-to-guides.md
[dita0]:
  https://docs.oasis-open.org/dita/dita/v1.3/errata02/os/complete/part0-overview/dita-v1.3-errata02-os-part0-overview-complete.html
[dita1]:
  https://docs.oasis-open.org/dita/dita/v1.3/errata02/os/complete/part1-base/dita-v1.3-errata02-os-part1-base-complete.html
[dita-typing]:
  https://docs.oasis-open.org/dita/dita/v1.3/errata02/os/complete/part1-base/archSpec/base/information-typing.html
[dita-maps]:
  https://docs.oasis-open.org/dita/dita/v1.3/errata02/os/complete/part1-base/archSpec/base/purpose-of-ditamaps.html
[im]: https://www.informationmapping.com/pages/information-mapping-methodology
[horn]: https://en.wikipedia.org/wiki/Robert_E._Horn
[eppo]: https://everypageispageone.com/the-book/
[minimalism]: https://en.wikipedia.org/wiki/Minimalism_(technical_communication)
[tgdp]: https://www.thegooddocsproject.dev/template
[tgdp-repo]: https://gitlab.com/tgdp/templates
[johnson]: https://idratherbewriting.com/blog/what-is-diataxis-documentation-framework
[arrants]: https://stevearrants.substack.com/p/documentation-frameworks-a-field
[gitbook]: https://gitbook.com/docs/guides/docs-best-practices/documentation-structure-tips
[atl-standards]: https://www.atlassian.com/work-management/knowledge-sharing/documentation/standards
[atl-sop]:
  https://www.atlassian.com/work-management/knowledge-sharing/documentation/standard-operating-procedures
[atl-process]:
  https://www.atlassian.com/work-management/knowledge-sharing/documentation/process-documentation
[atl-ssot]:
  https://www.atlassian.com/work-management/knowledge-sharing/documentation/building-a-single-source-of-truth-ssot-for-your-team
[atl-product]:
  https://www.atlassian.com/work-management/knowledge-sharing/documentation/product-documentation
[atl-design]:
  https://www.atlassian.com/work-management/knowledge-sharing/documentation/software-design-document
[govuk]: https://www.gov.uk/guidance/guide-to-governance-and-management-frameworks
[bailey-tw]: https://jeffbailey.us/blog/2025/10/12/fundamentals-of-technical-writing/
[bailey-list]: https://jeffbailey.us/blog/2026/01/27/a-list-of-writing-frameworks/
[docent]: https://trydocent.ai/blog/documentation-templates-12-ready-to-use-frameworks
