---
title: "Executable tariff law: deterministic derivations and conformance for the 2025–26 trade shock"
author: "Max Ghenis"
date: 2026-12-02
date-format: iso
kicker: working paper
revision: "4"
status: |
  Certification status (certificate `us-tariff-duty`, `axiom-oracles` `main` at `68ebb9cd7`, updated from `110b4dd6c` / `ea88758d2`): all four premises are computed and the certificate is decidable; its verdict is no. Conformant is false: the full-schedule comparison (a Yale-defined trajectory quotient of 9,913,304 evaluated cells out of 68,417,040 full-universe interval-cells, including 1,150,452 non-ad-valorem cells compared on authority components only) has zero unexplained mismatches across 15 observed disposition classes. The report declares 16 classes with receipts. Two of the observed classes remain axiom-attributed and open, covering 1,592,236 units in the forced-labor (1,499,038) and Brazil (93,198) Section 301 entry feeds, so the leg does not count as clean. Exercised is true (strict audited bridges over 19,118,619 cases; 15 fields varied, 15 constant entry-level facts and action-family flags disclosed). Executable is false (`computed_fail`: 100 chapter schedule outputs and one witness output are compile-bound, but only 10 reviewed values replay on one non-promised witness output, and engine binary provenance is SHA-256-only without a proven source build). Closed is false (`computed_open`: 16 pending seed instruments with additional families and four discovery channels open and an unknown denominator, 100 chapter schedule outputs and one witness output compiled separately with composition into a single program still open, and at least 31 open dependencies under seed-only enumeration, including 9802 partial value, Section 338, non-metal Section 232, the 2018 China lists, historical vintages, and unfed action families). Not certified, with its burndown named.
bibliography: research/references.bib
link-citations: true
format:
  axiom-paper-pdf: default
---

# Abstract {.unnumbered}

Tariff rates can cease legally before collection ends, so a statutory
rate needs a date, an instrument, and a derivation. We encode the
2025–26 United States tariff stack as versioned, instrument-cited
executable rules and reconcile their outputs cell by cell against Yale
Budget Lab's open tariff-rate tracker [@yaletracker_repo]. Five tariff
lines form a witness slice jointly selected so that every in-scope
authority binds somewhere. All 15,200 raw disagreements in 39,600
probe-date comparisons receive recorded dispositions, leaving zero
unexplained and zero open against the encoding at the pinned July 2026
snapshot. Two derivation-backed reference findings from the witness
slice were filed upstream and subsequently acknowledged and fixed by the
tracker's maintainers; two further schedule-scale Section 122 findings
remain open and unacknowledged. Deterministic generators extend the
schedule spine to 13,790 rated lines, 100 per-chapter compositions, and
25 grounded action-membership tables under identity, differential,
mutation, and byte-reproducibility gates. These schedule-scale artifacts
pass their generation gates; the program's machine-checked certificate
is decidable and its verdict is no, with the encoding and execution
gaps found by its checks named inside it, and the witness composition
still lacks a fail-closed off-slice guard. The companion paper reports the
weighted-rate analysis [@tariff_rates_companion].

```{=html}
<div id="why-2026-broke-tariff-lookup"></div>
<div id="toc-why-2026-broke-tariff-lookup"></div>
```

```{=latex}
\Needspace{5\baselineskip}
```

# Why 2026 broke tariff lookup {#sec-intro}

On February 20, 2026, the additional ad valorem duties imposed under
the International Emergency Economic Powers Act stopped being law. They
did not stop being collected. That morning the Supreme Court held in
*Learning Resources, Inc. v. Trump*, 607 U.S. 229 (2026)
[@learningresources2026], that "IEEPA does not authorize the President
to impose tariffs"; the same day, Executive Order 14389 [@eo14389_2026]
ordered that the duties "shall no longer be in effect and, as soon as
practicable, shall no longer be collected" — and named no date for the
second clause. The date arrived two days later in Customs and Border
Protection Cargo Systems Messaging Service bulletin CSMS #67834313
[@csms67834313_2026], instructing that collection would end for goods
entered on or after 12:00 a.m. on February 24. So the legal end of the
era's broadest tariff action — the IEEPA orders reached imports
economy-wide — is a court decision and an executive order, and its
operational end is an agency bulletin: three documents, two dates, four
days apart. Any dataset that records "the tariff on Chinese imports in
February 2026" as a single number has taken a position on which date
counts — and a dataset that does not publish its convention has taken
it silently.

That week is the 2025–26 tariff environment in miniature. Over
eighteen months, the United States imposed, modified, litigated, and
unwound overlapping duties under the base tariff schedule and six
overlay authorities — IEEPA, Section 232, Section 301, Section 201,
Section 122, and Section 338 — the authority set the reference panel of
@sec-reconciliation tracks as statutory rate columns. Alongside the
IEEPA orders and their termination: Section 232 national-security
actions across metals and manufactured goods; Section 301 actions
[@ustr2026forcedlabor] including a forced-labor program that determined
sixty investigations actionable at once, inserting a new chapter-99
note into the tariff schedule (U.S. note 52) with two rate tiers and
country-specific quotas; a Section 122 balance-of-payments surcharge
[@proc11012_2026] that ran at 10 percent for exactly its statutory
maximum of 150 days [@usc2132]; Section 201 safeguards on solar
equipment stepping down annually on a proclamation schedule to a 2026
expiry; and Section 338 duties. The seams between authorities are
themselves dated facts: the §122 surcharge expired at 12:01 a.m. on July
24, 2026 — the same day the forced-labor duties took effect. The tariff
schedule these overlays modify was a moving target in its own right:
the International Trade Commission's 2026 edition stood at Revision 15
by the first week of August [@hts2026rev15], and a revision can carry a
single surgical change — Revision 15's only entry amends one chapter-99
heading, zeroing the Section 232 rate on United Kingdom patented
pharmaceuticals from +10 percent [@bis2026ukpharma; @proc11020_2026],
three days after Revision 14.

The result is that the object researchers call "the statutory tariff
rate" became a function of four arguments — tariff line, partner
country, date, and legal interpretation — and the fourth argument is
the one nobody's spreadsheet has a column for. A rate query for a
solar module from Malaysia on February 22, 2026 has defensible answers
that differ by authority and by reading: the IEEPA overlay is legally
dead but still being collected for two more days, and the safeguard
duty's staged schedule has been expired for sixteen days. The
difference between the answers is not a data error. It is a fact
about how each authority ended, and an analysis of legal exposure
needs different dates than an analysis of customs revenue.

Reference datasets have handled this churn the way the trade-war
literature's datasets handled 2018–19: expert judgment applied by hand,
encoded in scripts, and published as numbers whose reasoning lives in
commit messages if it lives anywhere. The most complete of these for
2025–26 — Yale Budget Lab's tariff-rate-tracker, an open-source
pipeline that resolves the churn into an interval-encoded panel of
statutory rates by tariff line, country, and date, and the validation
reference we use throughout this paper — is very good. It is also the
product of judgment calls that a reader cannot mechanically audit:
which proclamation governs a line on a date, when a staged schedule
ends, which countries a general note diverts to a different rate
column. @sec-reconciliation and @sec-dispositions show what happens
when those calls are made checkable — including two places where the
best available reference and the underlying instruments disagreed at
our pinned snapshot, both subsequently confirmed and repaired upstream.

Our claim in this paper is narrow and, we think, timely: when the law
moves this fast, the honest representation of a tariff rate is not a
number but a dated derivation — a rule that cites the instrument that
set it, bounded by the instrument that ended it, executable so that
"the rate on date X" is computed rather than transcribed. The 2025–26
shock is the demonstration that this is not a formalist's luxury.
When rates change by proclamation monthly, die in two stages, and
expire into seams that begin the next program the same morning, the
derivation *is* the data.

The paper's contribution is a representation and validation regime:
the 2025–26 stack encoded as instrument-cited, version-dated rules,
reconciled against a separately developed reference on a five-line
witness slice, and extended by deterministic generation to the
schedule spine, per-chapter compositions, and action-membership tables.
The slice is jointly selected so that every in-scope authority binds
somewhere; it is not one independently representative line per
authority family. Weighted rate constructs and their application to
trade data belong to the companion estimation paper
[@tariff_rates_companion].

```{=html}
<div id="what-a-tariff-change-is-formally"></div>
<div id="toc-what-a-tariff-change-is-formally"></div>
```

# What a tariff change is, formally {#sec-formal}

Every rule in our encoding is a list of dated versions. A version has
an `effective_from` date, a formula or value, and a proof: one or more
atoms, each citing a path into a signed corpus of legal instruments and
quoting the operative text verbatim. A policy change appends a version;
it never edits one. The history is not metadata attached to the
representation — the history is the representation, and the engine
answers "the rate on date X" by selecting the version in force at X.

Three properties follow, and each one earns its keep in the 2025–26
record.

**Changes cannot outrun their instruments.** A version's proof atoms
cite corpus paths — a Federal Register document, a tariff-schedule
heading at a specific revision — and the corpus is ingested under
signed manifests before any encoding can reference it. There is no way
to encode "the §232 aluminum rate doubled" ahead of possessing the
proclamation that doubled it, and the citation carries an excerpt, so
a reviewer checks the claim against quoted text rather than against a
maintainer's memory.

**Endings are law, not deletions.** The IEEPA termination that opened
@sec-intro is encoded as a rule, not as the removal of one:

```yaml
# source: overlays/ieepa/termination.yaml@dbf09f44 (rulespec-us, excerpt)
- name: terminated_ieepa_additional_ad_valorem_duty_rate
  kind: parameter
  dtype: Rate
  source: Executive Order 14389 section 1
  metadata:
    proof:
      atoms:
        - path: versions[0].formula
          kind: parameter
          source:
            corpus_citation_path: us/rulemaking/federal-register/2026-02-25/2026-03832
            excerpt: "shall no longer be in effect"
  versions:
    - effective_from: '2026-02-20'
      formula: |-
        0
```

The terminated rate is a zero that took effect on February 20, 2026,
citing the order that zeroed it — the panel this encoding generates
carries the termination as a dated fact, exactly as it carries the
imposition. One scope note, stated precisely: this encodes the *legal*
endpoint, which is the semantics the reference panel publishes by
default and the semantics we reconcile against in @sec-reconciliation.
The operational wind-down of @sec-intro — CBP's February 24 collection
cutoff — is an agency bulletin, not a rule version in this encoding;
a parallel collection-status series sourced from such bulletins is
future work, and nothing in this paper's data should be read as
carrying it. A companion test evaluates the composed rates on the
one-day period of February 20 itself and asserts that the additional
duty no longer adds; the test is mandatory, so the change could not
have merged without pinning its own boundary.

**Schedule churn is encoded, not smoothed.** When the trade commission
issues a revision that restructures lines — consolidating headings,
retiring statistical suffixes — that restructuring is itself a dated
module (the aluminum family, for instance, carries a
revision-12 consolidation module alongside its rate overlays). A
downstream user never faces the silent question of which revision's
line structure a number refers to; the revision boundary is in the
derivation.

The engine's operational semantics are part of the claim, not an
implementation footnote. At the pinned engine revision `ffd82132`, they
are:

| Operation | Runtime rule | Consequence for this paper |
|---|---|---|
| Query time | Compare inclusive version bounds at the query period's start. | A day-grain query uses that day's start; intra-day legal cutoffs are not represented. |
| Version selection | Among applicable versions, select the greatest `effective_from`; a gap raises a missing-version error. Equal-start ties fall through to document order. | The encoding avoids relying on an equal-start tie as legal precedence. |
| Branch precedence | Evaluate the formula's authored, nested conditionals. The engine has no general tariff-authority hierarchy solver. | Exceptions and priority must be explicit inside each component formula. |
| Stacking | Add the component outputs explicitly in the composition formula. | No duty stacks merely because two instruments coexist. |
| Types and errors | Enforce declared scalar-versus-judgment shapes and reject unknown outputs, parameters, relations, or units; missing inputs, versions, or values; type mismatches; and division by zero. | `Rate` labels the composition's scalar output; it does not supply a duty base or turn a rate into money. |

The caller precondition is equally important. The composition defines
exact-line predicates for five witness lines and uses them within
components, but it does not require their disjunction as a top-level
domain guard. Outside the slice, the MFN component can fall through to
zero and, during the Section 122 window, a non-exempt line can receive
the blanket surcharge; their sum can therefore look plausible rather
than error. All tariff-composition comparisons in @sec-reconciliation
and @sec-dispositions restrict the input to the true five-line
intersection. A fail-closed guard and negative off-slice tests are
prerequisites for archival release.

Within that caller-enforced slice, the composed function maps a
(tariff line, partner country, query period) triple to the ex-post,
posted ad valorem component-rate stack under legal-date semantics. It
does not compute specific duties requiring physical quantities,
Section 232 duties requiring declared aluminum-content value, quota
position, or sub-monthly timing. Nor does it resolve entry-specific
facts such as in-transit exceptions or claimed exclusions, or
knowledge-time: `effective_from` records legal-valid time, so a
retroactive instrument enters the ex-post record when encoded. Those
uses need inputs and state absent from this function, and @sec-limits
repeats the boundary.

The full stack composes from these pieces. A composition module wires
the column rates of the tariff schedule to the authority overlays —
the Section 232 aluminum program (the witness composition's 232
family), the Section 301 families including the forced-labor program,
the per-country IEEPA reciprocal modules and their fentanyl-order
siblings, Section 122, Section 201, Section 338 — and the engine
evaluates the composed rate for a caller-restricted (line, country,
period) triple by resolving every overlay's version in force. Nothing
in the pipeline is hand-transcribed from a secondary source: the corpus
snapshot for this work comprises 138 signed versions — 47 Federal
Register instruments, 44 tariff-schedule revision snapshots, and 47
chapter-99 and general-note extractions — and every operative number
on the evaluated witness paths traces to one of them.

We do not claim this representation is novel as an idea; executable
encodings of statutes have a literature (@sec-related), and dated
parameters are standard in tax microsimulation. The claim is about
fit: 2025–26 tariff law is the environment where the alternatives
visibly fail, because the thing being represented changed character.
A rate that steps down on a proclamation schedule, dies in two stages,
or applies to a line that stopped existing mid-year is not a cell in a
table. It is a small legal argument, and the representation that
survives contact with it is the one that stores the argument.

**A worked trace.** Take the solar query of @sec-intro — the
crystalline-silicon cell line, one of the five witness lines of
@sec-reconciliation, from Malaysia on February 22, 2026 — and read the
actual rules at the pin rather than a stylized version of them. The
column-rate module contributes the line's general rate per the
tariff-schedule revision in force. The Section 201 component is an
explicit zero: its only operative version in the modeled temporal
window begins February 15, 2026, nine days after the safeguard's
staged schedule expired. The historical stages are not executable
versions in this component; its proof atoms document the derivation of
the operative zero by quoting the extension proclamation's staged
table (14.75, 14.5, 14.25, 14 percent, each period dated) and the
schedule's compiler's note that the safeguard has expired
[@proc10339_2022].
The operative formula is a constant; the legal argument for the
constant travels with it, which is the representation's point. The
IEEPA component resolves through the termination rule shown above:
from February 20 the termination's zero governs [@eo14389_2026], so
the legal-date answer carries no IEEPA contribution — while the
collection cutoff two days later [@csms67834313_2026] is, per the
scope note, outside this function's semantics. Every step is a
version lookup carrying instrument citations. A separate boundary
probe changes both the partner and date: at the February 24, 2026 probe
for solar cells from Canada, the pinned report shows both
implementations return column rate zero, IEEPA zero, Section 201 zero,
Section 122 at 0.10 — a total of exactly 10 percent, the
balance-of-payments surcharge standing alone atop an
otherwise-terminated stack. The "two defensible answers" of @sec-intro
become two different, explicit functions — and this paper's panel
computes the legal-date one.

```{=html}
<div id="cross-implementation-reconciliation-against-an-independent-tracker"></div>
<div id="toc-cross-implementation-reconciliation-against-an-independent-tracker"></div>
```

# Cross-implementation reconciliation against an independent tracker {#sec-reconciliation}

An encoding of tariff law can be internally consistent and wrong. The
check this section reports is a cross-implementation reconciliation:
derive the panel our rules imply and reconcile it, cell by cell,
against a reference built by people who never saw our code. We are
deliberate about the term. The reference — Yale Budget Lab's
tariff-rate-tracker [@yaletracker_repo; @budgetlab2026tracker] — was
separately developed, and the Budget Lab's published rate series are
already a benchmark other measurement work checks against
[@cavallo2026tracking], but both implementations
read the same public instruments, its spine defines the comparison
universe (an omission from that spine is invisible to this exercise),
and our encoding iterated against the visible disagreements until the
predicate held. That is reconciliation between independent
implementations — the standard validation practice of tax
microsimulation transplanted to tariffs — not a held-out evaluation;
the upgrades that would strengthen it (a frozen future snapshot, an
independently double-coded legal sample, a third implementation) are
stated future work.

One design choice governs the universe and is the first thing a
reader should know: the reconciliation runs on a **five-line witness
slice** of the reference's spine. The five tariff lines — beer
(`2203.00.0030`), ferromanganese (`7202.11.1000`), unwrought aluminum
(`7601.10.3000`), crystalline-silicon solar cells (`8541.42.0010`), and
inflatable balls (`9506.62.4040`) — were chosen so that every overlay
authority in scope has at least one line where it binds, and each is
crossed with all 240 partners and all 57 of the tracker's date
intervals. The slice is a pilot of the method at full derivational
depth, not a sample estimate of schedule-wide agreement: five lines
are roughly 0.025 percent of the lines behind the reference's
277-million-row panel, every number below is exact within the slice
and says nothing outside it, and extending the same machinery across
the schedule is the recorded next stage of this program. We chose
depth-first deliberately — the two reference-attributed findings of
@sec-dispositions were found by exhausting five lines, not by sampling
many — and the paper's claims are written at the slice's scale
throughout.

Definitions, so the numbers that follow are exact. A *cell* is a
(tariff line, partner, date-interval) row on the reference's spine;
each row carries one value per *concept slot* — the column rate, each
overlay authority, and the total — so mismatch counts by concept can
overlap on one row. An interval is *covered* when our encoded domain
spans it and *temporal debt* when it wholly predates that domain
(48,000 interval-cells here); an interval straddling the domain
boundary is clipped to its covered portion, with the clip recorded
(1,200 clip events in the artifact). A *comparison* evaluates one
covered row in both implementations at one probe date — 33 probe dates
per line-partner span the covered intervals, placed at interval
boundaries and their neighbors — at the reference's default legal-date
convention; a *match* is exact equality across every concept slot. A
*disposition* closes a mismatched comparison unit with a recorded
claim — an encoding defect (which must then be fixed), a
reference-attributed discrepancy (the standard of @sec-dispositions),
or a declared semantic difference — and a *tripwired exclusion* removes
a reference construct from scope entirely behind a machine-checked
guard that fails the build if the excluded construct's footprint moves.

The comparison totals below come from the pinned report, and the
disposition entry, class, and footprint claims from the authoritative
source, both in `axiom-oracles` at commit `dc1da3af`:

- report: `reports/axiom-yale-us-tariff-panel-all-2026-08-03.json`
- dispositions: `dispositions/us-tariff-panel.yaml` (updated 2026-08-03)

The reference is pinned at `c4307e51`, the encoding at `dbf09f44`, and
the engine at `ffd82132`:

- The reference panel materializes 277,303,920 rows; the reconciled
  slice is the five witness lines crossed with 240 partners over the
  tracker's 2025–26 coverage.
- The slice's 68,400 in-scope interval-cells (5 lines × 240 partners ×
  57 intervals) split into 20,400 covered and 48,000 temporal-debt
  cells — our encoded rule history begins 2026-02-15, later than the
  tracker's panel start, and the debt is the surfaced difference,
  carried into the usage limits of @sec-limits.
- The covered intervals yield 39,600 probe-date comparisons (5 lines ×
  240 partners × 33 probes): 24,400 exact matches (61.6 percent raw)
  and 15,200 mismatches, with zero evaluation errors.
- Every one of the 15,200 enters a disposition; none remain
  unexplained, and none are open against our encoding. The
  authoritative file partitions them into 30 entries — every mismatched
  unit appears in exactly one — and the class arithmetic closes
  explicitly: **15,200 = 8,283 `upstream_engine_gap` units in 10
  entries + 6,917 `explained_residual` units in 20 entries.** Its
  families include the IEEPA metals-exclusion layer, the column-2
  reference gap of @sec-dispositions, a Section 232 aluminum-content
  basis on beer, a free-trade-agreement preference layer, a Section 122
  metal exclusion, and the Section 201 safeguard expiry of
  @sec-dispositions; each entry records its concept, case selector, and
  instrument citations. At the concept level the mismatches sit in the
  Section 201 slot (7,887), the Section 122 slot (4,560), and the
  column-rate, IEEPA, and Section 232 slots (594, 476, 1,920) — concept
  counts overlap where one cell mismatches several concepts, so they
  exceed the 15,200 distinct units. In the authoritative dispositions,
  the MFN footprint is 594 units: 528 in the column-2 family plus 66 in
  the preference family. @sec-dispositions walks the two
  reference-attributed classes we escalated upstream; the remaining
  classes are recorded cell-by-cell in the same artifacts.
- Four reference constructs are excluded by tripwire, by name: the
  tracker's residual `other` column, its China-semiconductor 301 rate
  column, its stacking-output columns, and its Swiss-framework
  construct — each excluded for a recorded technical reason (zero
  exposure in the covered window or a construct our composition
  deliberately does not mirror), each with a guard that reds the build
  if its footprint becomes nonzero.

@tbl-scoreboard consolidates the waterfall. All ten in-scope
policy-construct records have `covered: true`; four other records are
excluded with tripwires. This record field is distinct from the covered
interval-cell term defined above. The conformance predicate — all
in-scope policy records covered, unexplained equals zero, open
encoding-attributed equals zero — holds on the witness slice. We report
the 61.6 percent raw match rate as prominently as the zero because the
two numbers mean different things: the raw rate is what falls out
before any human judgment; the zero is what survives after every
judgment is recorded, attributed, and exposed to audit. A reader who
distrusts our dispositions can recompute the raw rate from the
committed artifacts and re-litigate any cell.

The comparison machinery earned its own scrutiny before we trusted
its numbers. Adversarial review showed that early harness versions
could report vacuous agreement (a slim CI artifact corrupted totals;
an all-zero column compared equal to an all-zero column it should never
have matched), and the reviews killed those with mutation tests —
deliberately corrupted inputs a sound harness must catch. The final
harness binds each panel row to a content digest and rebuilds
byte-identically. Mutation tests validate the comparator, not the
law — the legal-correctness burden rests on the instrument citations of
@sec-formal and the derivation standard of @sec-dispositions.

We also measured the reference's reproduction cost in a supervised
local rebuild and reported the unexpectedly large resource envelope
upstream (issue #25), alongside a proposal that the project publish its
per-vintage line-level panel as a release artifact (issue #26). Because
that measurement receipt is not committed at the named pins, this paper
does not use its numerical value as evidence.

```{=html}
<div id="when-the-oracle-disagrees-dispositions-with-legal-derivations"></div>
<div id="toc-when-the-oracle-disagrees-dispositions-with-legal-derivations"></div>
```

# When the oracle disagrees: dispositions with legal derivations {#sec-dispositions}

A conformance run that ends in disagreement forces a choice with three
honest outcomes: the encoding is wrong (fix it), the reference is
wrong (demonstrate it), or the two are answering different questions
(declare it). The disposition machinery exists to make the second and
third outcomes as auditable as the first. A disagreement attributed to
the reference cannot be waved through; it requires either the
reference maintainer's acceptance or a derivation from the governing
instruments independent of both implementations' code — the
proclamation's own table, the schedule's own note — recorded beside
the cells it explains, with the cells enumerated by an applicability
predicate rather than by hand. Until the maintainer responds, the
honest name for such a finding is author-attributed, derivation-backed,
and maintainer-unacknowledged. The rule's purpose is to block the
tempting failure mode — "our number differs, theirs is probably
wrong" — by pricing that claim at a legal argument.

Two derivations from the pinned July 24, 2026 reconciliation snapshot
(`c4307e51`) illustrate the standard. Both were filed upstream as
issues, and both were subsequently acknowledged and fixed by the
tracker's maintainers.

**A safeguard rate outliving its schedule.** The Section 201 solar
safeguard's extension proclamation (10339) sets a staged duty
schedule in its annex, verbatim: 14.75 percent through February 6,
2023, then 14.5, then 14.25, then 14 percent through February 6,
2026 — and nothing after. The current tariff schedule corroborates
the end: the compiler's note on the affected headings reads "this
subheading and its related note … have expired." At the pinned
snapshot, the reference carries a flat 14.5 percent on the affected
lines past the terminal date, which is wrong on two axes at once — 14.5
was the *second* year's rate, stale since February 2024, and every rate
is expired after February 2026. For the modeled temporal window, our
Section 201 component's operative version is an explicit zero. Its
proof atoms document the historical stages and the expiry; the stages
themselves are not executable versions in that component. The
disagreement's recorded footprint is the affected lines after the
schedule moves, enumerated in the disposition artifact (the Section 201
concept slot's 7,887 mismatched units of @sec-reconciliation are
dominated by this class). The derivation — proclamation
[@proc10339_2022], annex table, terminal date, the schedule's own
expiry note — is recorded in the disposition file, and the finding was
filed upstream as issue #27 with the same citations.

**Four countries on the wrong rate column.** The tariff schedule's
General Note 3(b) [@hts2026rev15] directs that "the rates of duty shown
in column 2 shall apply to products, whether imported directly or
indirectly, of the following countries and areas": the Republic of
Belarus, Cuba, North Korea, and the Russian Federation. At the pinned
snapshot, the reference's parser has no column-2 branch, so those four
countries inherit column-1 base rates throughout its panel. The
disagreement is systematic rather than episodic — within the witness
slice it touches four of the five lines for the four partners (beer
escapes: its column-2 rate is specific rather than ad valorem, so the
ad valorem panel shows no gap there), and nothing in the parser limits
it to the slice — and the derivation is a single sentence of the
schedule's own general notes, with the note's cross-reference to the
Russia and Belarus additional-duty headings compounding the gap. Filed
upstream likewise as issue #28.

**Upstream resolution and open filings.** At our initial August 2026
draft, both filings sat unacknowledged in the tracker's issue queue. On
October 30, 2026, the Yale Budget Lab maintainers formally acknowledged
and closed both issues as fixed on `master`: issue #27 was resolved by
commit `5405f45` (setting `expiry_date: '2026-02-06'` on the
Proclamation 10339 solar safeguard, pinned by a build-time regression
test and shipped in published vintages from August 11, 2026 onward),
and issue #28 was resolved by PR #22 (merged August 10, 2026, modeling
column-2 rates for Cuba and North Korea always, and Russia and Belarus
from Public Law 117-110 on April 9, 2022, off the HTS `other` field via
`apply_column_2_rates()` while logging the remaining specific/compound
and §232 derivative boundaries as entries S11 and F9 in the tracker's
`docs/statutory_deviations.md` registry). Our other filings in the
tracker's issue queue — a locale-sensitivity bug that corrupted country
matching (issue #23, with PR #24), the measured build envelope of
@sec-reconciliation (issue #25), the proposal to publish the
per-vintage line-level rate panel as a release artifact (issue #26;
the project publishes model output releases separately under issue #7),
and the two schedule-scale Section 122 findings reported in
@sec-incidence (issues #34 and #35, with PR #36) — remain open and
maintainer-unacknowledged as of December 2, 2026 (we confirmed on
tracker commit `12d6df3d` that `9031.49.70` remains in
`scripts/build_s122_exempt_conditions.R`). Since our pinned July 24
snapshot, the tracker itself has also advanced eight schedule revisions
through HTS 2026 Revision 23 (PR #45, November 25, 2026, extending its
horizon to June 30, 2027, ingesting forced-labor Section 301 rates off
the HTS in PR #31, splitting USMCA claim shares at the Supreme Court
ruling in PR #41, and repairing its Section 232 annex parser in PR #43).
None of our filings are offered as fault-finding. A reference strong
enough to validate against is a reference worth strengthening, and the
economics of the exchange favor everyone: the tracker gave us the spine
that made our zero meaningful, and the conformance run gave the tracker
two defects located to the instrument and the line, for free.

The dispositions are the paper's answer to a question every validation
exercise should face: what happens to your zero when the reference is
imperfect? An unexplained-zero predicate against an imperfect
reference is achievable only with an escape valve, and the escape
valve is where validation exercises usually rot. Ours is load-bearing
and inspectable — every escaped cell names its instrument — and the
tripwires of @sec-reconciliation patrol its edges. When the reference
updates, the dispositions are re-litigated against the new panel, not
grandfathered: acceptance upstream converts them to fixed cells — as
occurred for issues #27 and #28 on subsequent tracker vintages — while
a counter-derivation converts them to encoding bugs. Either outcome
improves the public record, which is the point of validating in the
open.

```{=html}
<div id="deterministic-generation-and-evidence-gates"></div>
<div id="toc-deterministic-generation-and-evidence-gates"></div>
```

# Deterministic generation and evidence gates {#sec-generation}

Every reported result is tied either to a committed pin or to an
explicitly hash-pinned local receipt, and the machinery was built by AI
agents under human-directed gates. The distinction matters: the local
receipts and several review records still require archival inclusion,
so this draft does not claim that every result is yet publicly
recomputable.

**The gates.** Corpus documents enter under signed manifests; an
encoding cannot cite what the corpus does not hold. Every rule change
must compile, must carry proof atoms whose excerpts appear in the
cited document, and must pass companion tests that pin behavior at its
effective boundaries — the merge machinery refuses the change
otherwise. Panel derivations bind each row to a content digest and
rebuild byte-identically. Conformance reports pin the reference
commit, the engine build, and the encoding revision they were computed
from, and the scoreboard numbers quoted in this paper carry their
snapshot hashes because the live reports refresh as the encoding
grows.

**The adversary.** The comparison harness and deterministic generators
received same-project cross-model adversarial review. The reviews found
concrete failures, including vacuous comparison and malformed generated
proof wrapping; the associated regression and mutation
tests are part of the technical evidence. The round counts and final
no-finding verdicts are only retrospective development provenance. The
exact component prompts, model versions and settings, adjudication
record, and prospective stopping or restart rules were not preserved,
so the sequence cannot establish convergence or a defect probability.
Archiving those materials is a prerequisite for treating review as a
reproducible protocol.

**The division of labor.** Model-written code, model-run reviews,
machine-checked gates — and human judgment exactly where it is
load-bearing: scope decisions (what counts as law versus estimation),
the disposition standard of @sec-dispositions, anything that leaves the
project (upstream reports, this paper), and the decision to ship. We do
not claim the review regime is external certification — reviewer and
authors sit inside one project, and a separately governed verification
protocol is future work. The committed encodings, corpus manifests,
comparison report, generation records, and gate evidence are pinned and
inspectable. The disposition mirror and component-review protocol have
the specific release limitations stated below; review verdicts do not
substitute for those artifacts.

Within this project, the useful products of adversarial review were
the defects it exposed and the tests and receipts added in response.
Those artifacts, rather than a trajectory toward a no-finding verdict,
carry the evidentiary weight.

```{=html}
<div id="deterministic-generation-at-schedule-scale"></div>
<div id="toc-deterministic-generation-at-schedule-scale"></div>
```

## Deterministic generation at schedule scale {#sec-spine}

The witness slice's hand-built line modules extend to the full
schedule by generation rather than authorship. A deterministic
generator reads the corpus-pinned Revision 15 snapshot — the exact
bytes, hash-pinned, that the corpus retains for that release — and
emits per-chapter rule modules covering every rated line: 13,790 lines
across 98 active chapters (chapters 1–99 excluding reserved chapter 77),
packaged as 100 generated modules (97 ordinary chapters plus three
chapter-99 sub-shards). Each module publishes general and column-2 rate
tables over ad valorem and Free lines alongside total-partition
disposition tables over all lines (ad valorem 6,247, Free 5,795,
specific 777, conditional 548, compound 326, component-valued 93,
column-2-only 4). A line whose column text is a specific, compound, or
component-valued duty gets an explicit classification and no rate cell;
the machinery refuses to force-parse what it cannot represent. The same
refusal caught the schedule's own data repair: the one column-2 change
between the 2025 basic edition and Revision 15 across 11,504 common
base lines is a trailing-slash typo the publisher fixed, which the
partition classified as conditional rather than misreading as a rate.

Every table cell carries a proof atom citing its line's provision with
a verbatim body-line excerpt — 48,479 atoms across the full schedule —
validated against a corpus version that normalizes all 29,845
HTS-numbered rows of the pinned snapshot to per-line provisions. The
generation is gated three ways: the generated cells must reproduce the
encoded rates of the three hand-built witness line modules that carry
rate cells exactly, with expectations parsed from those modules rather
than from any secondary record; emitting twice must produce identical
bytes; and the base general-rate column must show zero changes between
the 2025 basic edition and Revision 15, which it does across 11,504
common base lines. A single dated version per line therefore rests on a
verified endpoint comparison for those lines' general column; chapter
99's action headings and the 66 base lines born mid-window carry the
snapshot's value at a nominal date, with per-revision versioning
recorded as composition-layer work. One structural fact stays out of
statutory parameter space deliberately: the map from ten-digit
statistical lines to their rate-bearing ancestors is emitted as a
generated data artifact, held for the archival release, because its
synthetic integer keys appear nowhere in provision text and therefore
cannot meet the grounding standard the rate cells meet.

Two findings from building the feedstock bear on anyone consuming the
schedule programmatically. The USITC's live export endpoint accepts a
release parameter and silently ignores it — a January 2025 request
returns headings that did not exist until April 2025 — so frozen
vintages exist only where someone retained them; the corpus retains the
full revision series for 2025 and 2026 as pinned snapshots. And at the
table stage, applying a line's rate to an entry was composition-layer
work each module declared as a deferred output: the tables publish
what the schedule says, at full coverage, and leave the five-line
witness composition of @sec-formal and @sec-reconciliation untouched.
The next subsection lands that deferred layer.

```{=html}
<div id="composition-at-schedule-scale-and-its-measured-boundary"></div>
<div id="toc-composition-at-schedule-scale-and-its-measured-boundary"></div>
```

## Composition at schedule scale and its measured boundary {#sec-composition}

The composition layer extends the same way: a second deterministic
generator emits one composition per chapter shard — 100 modules — each
importing its chapter's generated tables and replicating the witness
composition's authority components, proof atoms, declared-entry
surface, and effective windows verbatim, with chapter routing left in
entry preparation. Keeping 100 same-inventory siblings distinct under
the repository's static gates takes a documented lossless serialization
(per-chapter redundant parentheses and temporal-key spelling for
substantive formulas, chapter-prefixed names for four scalar-literal
parameters whose bare values admit no parenthesization, one directory
per chapter), and the generator asserts reverse-substitution equality
against witness bytes for every transformed rule. Four gates held: the
full battery validates 100 of 100 modules; independently compiled
generated compositions reproduce the hand-built witness on 90-cell
country-by-date grids for both non-pilot witness chapters with zero
component or total deltas; an independent second parser, sharing
nothing with the first path but the pinned snapshot bytes, re-derives
all 48,479 table cells and all 13,790 rated lines exactly, and fails on
a single mutated cell; and double emission is byte-identical.

Because these generated chapter compositions replicated the witness's
five literal line equalities, replaying the witness slice reproduced
all 1,300 extract comparisons exactly while leaving non-witness tariff
lines outside the overlay actions. The action-incidence layer removes
that composition boundary by replacing exemplar equalities with
grounded membership semantics while retaining the hand-built witness as
its oracle.

```{=html}
<div id="encoding-the-action-incidence-layer"></div>
<div id="toc-encoding-the-action-incidence-layer"></div>
```

```{=latex}
\Needspace{5\baselineskip}
```

## Encoding the action-incidence layer {#sec-incidence}

Chapter 99 notes state which ordinary tariff provisions receive each
action heading, and because they enter the corpus as page-level
provisions, membership can be grounded at the same proof-atom standard
as a rate cell. The text itself dictates the required code widths: the
Section 232 steel note directs that its headings apply to articles
classifiable in its listed provisions under "(iii) Articles of steel,"
and the aluminum note specifies that a reference to a heading or
subheading covers "all its subordinate provisions (both legal and
statistical)," requiring four- and six-digit scope alongside the eight-
and ten-digit numbers used elsewhere.

A declarative note grammar identifies each governing subdivision, its
page-spanning bounds, its action, and its printed code widths, emitting
25 membership tables with 12,227 grounded rows that preserve heading
and subheading widths for primary Section 232 scope. A structurally
independent second parser — sharing only the pinned notes bytes, with
neither the generator's prose boundaries nor its number recognizer —
reproduced every emitted set exactly. Reconciling those sets against
the Yale tracker's membership resources assigned every difference to a
vintage, partial-value, or statistical-level disposition.

The composition generator then replaced the five exemplar equalities
with membership-semantic inputs and added a Section 232 steel component
grounded on heading `9903.82.02`, leaving the hand-built five-line
witness unchanged as its oracle. That separation caught a coupling
defect immediately: feeding general membership flags into the exemplar
slots caused the witness to zero Section 122 on Section 301-member
lines — an artifact of the exemplar equalities rather than the statute.
We repaired the coupling in the generated source and added a gate that
enumerates every coupling cell and requires equivalence on the witness
mapping.

Reconciling the generated incidence layer against the tracker also
surfaced two further author-attributed implementation findings, both
filed upstream: a chapter-98 partial-value sequencing defect in the
Section 122 path (issue #34) and a phantom `9031.49.70` civil-aircraft
row absent from U.S. note 2(aa)(iv) and General Note 6 across the
checked schedule revisions (issue #35, with PR #36). Unlike the two
earlier witness-slice findings of @sec-dispositions — General Note 3(b)
column-2 rates (issue #28) and the expired Section 201 solar safeguard
(issue #27), both subsequently acknowledged and fixed upstream — issues
#34 and #35 remain open and maintainer-unacknowledged as of this
revision. @tbl-artifacts summarizes the schedule-scale artifacts,
generation gates, and current certificate premises.

```{=html}
<div id="uses-and-limits"></div>
<div id="toc-uses-and-limits"></div>
```

# Uses and limits {#sec-limits}

The witness-slice conformance result of @sec-reconciliation is confined
to the five witness lines and the encoded temporal window (beginning
2026-02-15). It is not a schedule-wide certificate or a held-out
evaluation: both implementations read the same public instruments,
Yale's spine defines the comparison universe, and the encoding iterated
against visible disagreements. The hand-built witness composition has
no fail-closed top-level guard, so callers must enforce the five-line
domain; unsupported lines can return plausible values rather than
errors.

The generated schedule spine, compositions, and incidence tables of
@sec-generation pass their generation gates, establishing grounded
generation, identity against the witness where tested, differential
agreement, mutation sensitivity, and byte reproducibility. Generation
gates alone do not constitute a certificate. Over the schedule-wide
trajectory quotient of 9,913,304 evaluated cells, the program's
machine-checked certificate (`us-tariff-duty`, summarized in the status
note above and @tbl-artifacts) computes all four premises and returns
verdict **no**: `exercised` is true, while `conformant`, `executable`,
and `closed` are false, with the pinned certificate naming the
blockers recorded by its checks.

Subsequent internal audits on the pinned `96d5e7c1` generated
compositions also identified two encoding defects beyond the
certificate's open entry-feed classes — double-counting China Section
301 on the generated beer exemplar (`rulespec-us` PR #1398) and
double-charging Section 232 aluminum and steel on dual-listed lines
such as `7614.10.10.00` (`rulespec-us` PR #1408) — alongside draft
encodings for U.S. note 50 and note 52 incidence (`rulespec-us` PR
#1383) and Section 338 suspension timing (`rulespec-us` PR #1388).
All four remain open draft PRs pending a repository-level provenance
policy for deterministic generator-emitted RuleSpec modules under the
generated-content guard. In addition, `axiom-oracles` issue #631
records that the committed v1 schedule-scale classification receipt
predates the harness's schema-v2 migration, so regenerating the full
comparison against current tracker vintages (now at HTS 2026 Revision
23, eight revisions past our August 3 Revision 15 corpus snapshot)
requires landing the provenance policy and draft fixes followed by a
fresh full-schedule campaign run. Specific and compound duties,
content-value bases, quota state, entry-specific exceptions,
collection-date semantics, and sub-day cutoffs remain outside the
function described here. Weighted rate analysis is delegated to the
companion paper [@tariff_rates_companion].

```{=html}
<div id="related-work"></div>
<div id="toc-related-work"></div>
```

# Related work {#sec-related}

**Tariff-rate data for the trade-war literature.** The empirical
literature on the 2018–19 tariffs built its rate data by hand, wave by
wave. Fajgelbaum, Goldberg, Kennedy, and Khandelwal digitized each
wave's product lists and statutory rates from the official
announcements to estimate the trade war's incidence
[@fajgelbaum2020return]; Amiti, Redding, and Weinstein assembled the
same sequence for pass-through event studies [@amiti2019impact;
@amiti2020whos]; Flaaen and Pierce mapped tariff-line changes into
industry exposure measures [@flaaen2019disentangling]. In each case the
tariff schedule is a bespoke research input, frozen at publication.
Bown's widely used trackers institutionalized the hand-compiled
approach as a maintained public timeline [@bown2021uschina;
@bown_piie_chart]. The 2025–26 environment strains this tradition on
two margins the earlier waves mostly spared it: authority count
(a base schedule plus six overlay authorities with distinct
lifecycles) and tempo
(terminations, expiries, and revision-level rate surgery inside single
months). Teti's Global Tariff Database extends statutory rate coverage
impressively in space and time — two hundred importers back to 1988 —
but at HS-6, without the 2025–26 emergency authorities, and as data
rather than executable derivations [@teti2024missing].

**The tracker we validate against.** The nearest neighbor to our
statutory panel is its own validation reference. Yale Budget Lab's
tariff-rate-tracker is an open-source pipeline producing an
interval-encoded panel of statutory rates at the tariff-line ×
country level for the 2025–26 regime (recently extended to June 2027
under HTS 2026 Revision 23), built from the trade commission's schedule
archives with documented policy parameters and a maintained statutory
deviations registry (`docs/statutory_deviations.md`)
[@yaletracker_repo; @budgetlab2026tracker]; the Budget Lab's published
rate series are already a benchmark other measurement work checks
against [@cavallo2026tracking] (the citation benchmarks the Lab's
report series; the tracker tool itself is newer). We are not,
therefore, the first executable statutory tariff panel; the tracker is
one, and a good one. The contribution is the form and what the form
enables: rules at the instrument grain, each version citing and quoting
its legal source, with mandatory boundary tests — versus one pipeline
whose judgment calls live in code — and, on top of that form, a
cross-implementation conformance regime. We found no formal citation of
the tool itself in our August 2026 web-bounded search (four months
after its release), which suggests — though a negative search cannot
establish — that the reconciliation in @sec-reconciliation is the first
external research engagement with the tracker's internals; the
derivation-backed defect reports of @sec-dispositions — two of which
were subsequently confirmed and fixed upstream — are what that
engagement produces when a disagreement survives audit.

**Rules as code and calculator validation.** Executable encodings of
law have an established line: OpenFisca's deployed tax-benefit
engines [@openfisca], Catala's formally grounded statute-to-code
language [@merigoux2021catala], and the policy agenda articulated for
rules-as-code generally [@mohun2020cracking]. Cross-validation is
likewise institutionalized practice in tax microsimulation — NBER's
TAXSIM as a reference implementation [@feenberg1993introduction],
EUROMOD's country-report validation regime [@sutherland2013euromod],
and maintained harnesses that reconcile independent calculators
line-by-line [@taxcalculator_taxsim_validation]. To our knowledge that
culture had not previously reached trade law. Tariffs are, if anything,
the easier target for it — the instruments are public, the schedule is
versioned by the issuing agency, and the reference tracker already
exists — and the 2025–26 record supplies the volatility that makes the
exercise informative rather than ornamental.

```{=html}
<div id="data-and-code-availability"></div>
<div id="toc-data-and-code-availability"></div>
```

# Data and code availability {#sec-availability}

The rules layer is distributed across committed open-source projects.
`axiom-corpus` retains the signed legal-instrument and tariff-schedule
snapshots and their manifests. `rulespec-us` contains the tariff
composition, authority overlays, deterministic schedule and incidence
generators, generated modules, and companion tests. `axiom-oracles`
contains the comparison harness, conformance reports, authoritative
disposition source, closure ledger, and machine-checked program
certificate. The Yale reference is pinned at `c4307e51`.

The authoritative witness-slice disposition evidence is
`dispositions/us-tariff-panel.yaml` in `axiom-oracles` at commit
`dc1da3af`: 30 entries covering 15,200 units. Its public mirror at the
same pin is stale and is not evidence for this paper; regeneration plus
a synchronization tripwire remains an archival prerequisite. Exact
component-review prompts, model versions and settings, adjudication
records, and prospective stop/restart rules were not preserved, so
review-round counts remain development provenance.

**Pinned revisions.**

- Witness encoding: `rulespec-us` `dbf09f44eddd00b7ad5520f89371ebe8fdf0b7df`
- Engine: `axiom-rules-engine` `ffd8213271947b0189a9dd61a055c1e0e78908a0`
- Witness snapshot: `axiom-oracles` `dc1da3af067c50fa7138458faf3703b4b9efd7cb` (reconciliation report and dispositions)
- Corpus feedstock: `axiom-corpus` `bef19f24206a9de4ef29d9ba2b5924f3cc6a00c6` (Revision 15 schedule and chapter-99 notes)
- Generated schedule spine and compositions: `rulespec-us` `f062088f` (spine), `747d54f5` (compositions), `956a5474` (action-incidence tables), `96d5e7c1` (decoupled compositions and heading `9903.82.02` steel component)
- Program certificate (`us-tariff-duty`): `axiom-oracles` at `68ebb9cd7`
  (updated from initial mint `110b4dd6c` and re-mint `ea88758d2`).
  [Certificate](https://github.com/TheAxiomFoundation/axiom-oracles/blob/68ebb9cd7a4270ae9d7ad06b53a5e6680536468c/certificates/us-tariff-duty.json),
  [schedule report](https://github.com/TheAxiomFoundation/axiom-oracles/blob/68ebb9cd7a4270ae9d7ad06b53a5e6680536468c/conformance/detail/us-tariff-schedule.json),
  [exercise census](https://github.com/TheAxiomFoundation/axiom-oracles/blob/68ebb9cd7a4270ae9d7ad06b53a5e6680536468c/conformance/exercise-census.json)
  and [receipt](https://github.com/TheAxiomFoundation/axiom-oracles/blob/68ebb9cd7a4270ae9d7ad06b53a5e6680536468c/axiom_oracles/bridges/exercise_receipts/us-tariff-schedule.json),
  [execution receipt](https://github.com/TheAxiomFoundation/axiom-oracles/blob/68ebb9cd7a4270ae9d7ad06b53a5e6680536468c/conformance/executable/us-tariff-witness.json),
  and [closure ledger](https://github.com/TheAxiomFoundation/axiom-oracles/blob/68ebb9cd7a4270ae9d7ad06b53a5e6680536468c/conformance/closure/us-tariff-duty.yaml).

The gate evidence archive remains in the project lane pending archival
release. No archival release accompanies this working paper.

**AI-use disclosure.** The encodings, generators, tests, and reviews
described in @sec-generation were produced by AI agents under the
stated gates, with human direction of scope, dispositions, upstream
communication, and publication. This manuscript was drafted by the
authoring agents from a primary-source-verified fact base and revised
through hostile, round-diff, red-team, and fresh-eyes referee passes.
The human author is responsible for all claims.

{{< pagebreak >}}

# Appendix: tables {.unnumbered}

```{=html}
<div id="table-1-conformance-scoreboard-at-the-pinned-snapshot-3"></div>
<div id="toc-table-1-conformance-scoreboard-at-the-pinned-snapshot-3"></div>
```

| Quantity | Value |
|---|---|
| Witness slice | 5 HTS-10 lines × 240 partners × 57 intervals |
| In-scope interval-cells | 68,400 = 20,400 covered + 48,000 temporal debt |
| Probe-date comparisons | 39,600 (33 probes per line-partner) |
| Exact matches / mismatches (raw) | 24,400 / 15,200 (61.6% raw) |
| Authoritative disposition partition | 30 entries: 10 / 8,283 `upstream_engine_gap` + 20 / 6,917 `explained_residual` = 15,200 units |
| Per-concept mismatch slots (overlapping) | §201: 7,887; §122: 4,560; §232: 1,920; MFN: 594 (528 col. 2 + 66 pref.); IEEPA: 476 |
| In-scope policy records with `covered: true` | 10 / 10 |
| Unexplained disagreements | 0 |
| Open disagreements attributed to the encoding | 0 |
| Tripwired scope exclusions | 4 (`other`, `rate_301_cs`, `stacking_outputs`, `swiss_framework`) |
| Reference-attributed units, classified with evidence | 8,283 |
| Boundary-straddle clip events recorded | 1,200 |
| Corpus versions grounding the witness encoding | 138 (47 FR + 44 HTS + 47 notes) |

: Conformance scoreboard at the pinned witness-slice snapshot (@sec-reconciliation). Sources in `axiom-oracles` at `dc1da3af`: report `reports/axiom-yale-us-tariff-panel-all-2026-08-03.json`, authoritative dispositions `dispositions/us-tariff-panel.yaml`, and reference `Budget-Lab-Yale/tariff-rate-tracker` at `c4307e51`. {#tbl-scoreboard}

| Layer or premise | Scale and scope | Pin | Gate or certificate status |
|---|---|---|---|
| Generated rate spine (@sec-spine) | 13,790 rated lines across 98 active chapters (100 modules; 48,479 proof atoms; 29,845 HTS rows) | `rulespec-us` `f062088f`; `axiom-corpus` `bef19f24` | Passes witness identity, double-emit determinism, and 11,504-line 2025–26 base stability gates |
| Chapter compositions (@sec-composition) | 100 chapter-shard modules replicating witness overlays | `rulespec-us` `747d54f5` | Passes 100/100 validation, 90-cell witness parity, independent parser + mutation gate, and 1,300-cell replay |
| Action-incidence layer (@sec-incidence) | 25 membership tables (12,227 grounded rows) + `9903.82.02` steel component | `rulespec-us` `956a5474`, `96d5e7c1` | Passes independent second-parser parity, oracle reconciliation, and coupling-cell gate |
| Certificate: `conformant` | 9,913,304 quotient cells (68,417,040 full-universe; 1,150,452 components-only) | `axiom-oracles` `68ebb9cd7` | **False**: 0 unexplained, but 1,592,236 axiom-attributed-open units (forced-labor + Brazil §301) |
| Certificate: `exercised` | 19,118,619 cases; 15 varied / 15 constant fields | `axiom-oracles` `68ebb9cd7` | **True**: strict audited bridges, constant entry facts disclosed |
| Certificate: `executable` | 100 chapter schedule outputs + 1 witness output, compile-bound | `axiom-oracles` `68ebb9cd7` | **False** (`computed_fail`): 10 replayed values on 1 non-promised witness output; SHA-256-only binary provenance |
| Certificate: `closed` | `us-tariff-schedule-ensemble-v1` closure ledger | `axiom-oracles` `68ebb9cd7` | **False** (`computed_open`): 16 pending seed instruments (unknown denominator), composition into a single program still open, 31+ open dependencies |

: Schedule-scale generated artifacts, verification gates, and current `us-tariff-duty` certificate premises (@sec-generation and @sec-limits). Overall certificate verdict: **no** (`certified.value = false`). {#tbl-artifacts}

```{=html}
<div id="quarto-appendix"></div>
<div id="quarto-bibliography"></div>
```

# References {.unnumbered}

::: {#refs}
:::
