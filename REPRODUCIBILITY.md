# Reproducibility index

This index collects the revisions pinned in the manuscript’s Data and code availability section, plus the certificate revisions named in the status callout.

| Project or artifact | Pinned revision | What it reproduces |
|---|---|---|
| `rulespec-us` witness encoding | `dbf09f44eddd00b7ad5520f89371ebe8fdf0b7df` | Tariff composition and authority overlays used by the witness evaluation. |
| `axiom-rules-engine` | `ffd8213271947b0189a9dd61a055c1e0e78908a0` | Exact evaluation of the encoded rules. |
| `axiom-oracles` witness reconciliation snapshot | `dc1da3af067c50fa7138458faf3703b4b9efd7cb` | Comparison harness, witness-slice comparison report, conformance evidence, and authoritative 30-entry disposition source. |
| Budget Lab at Yale tariff-rate tracker | `c4307e514196618afcbf88cf7fd33746417eeabf` | The reference tariff trajectory used for cell-by-cell reconciliation (July 24, 2026 snapshot). |
| `axiom-corpus` Revision 15 feedstock | `bef19f24206a9de4ef29d9ba2b5924f3cc6a00c6` | Signed legal-instrument manifests, Revision 15 full-schedule rate provisions (29,845 HTS rows), and chapter-99 notes (805 provisions). |
| `rulespec-us` schedule spine | `f062088f` | Deterministically generated full-schedule rate tables (13,790 rated lines, 100 chapter modules). |
| `rulespec-us` generated compositions | `747d54f5` | Generated chapter compositions and their validation artifacts. |
| `rulespec-us` action-incidence tables | `956a5474` | Action-family incidence tables (25 tables, 12,227 grounded rows) and differential checks. |
| `rulespec-us` decoupled compositions | `96d5e7c1` | Decoupled compositions and the heading-`9903.82.02` steel component. |
| `axiom-oracles` program certificate | `68ebb9cd7` | `us-tariff-duty` certificate cited by the status callout and Table 2 (updated from initial mint `110b4dd6c` and re-mint `ea88758d2`). |

Abbreviated revisions are recorded exactly as cited by the manuscript. The availability section also notes that the public disposition mirror at the reconciliation pin is stale and is not evidence for the paper’s claims.

## Pinned certificate evidence

The artifacts below are in `TheAxiomFoundation/axiom-oracles` at `68ebb9cd7a4270ae9d7ad06b53a5e6680536468c`. To read one from a local checkout, run `git -C /path/to/axiom-oracles show 68ebb9cd7:<path>` with the path shown in the table.

| Artifact path | Receipt fields and values |
|---|---|
| [`certificates/us-tariff-duty.json`](https://github.com/TheAxiomFoundation/axiom-oracles/blob/68ebb9cd7a4270ae9d7ad06b53a5e6680536468c/certificates/us-tariff-duty.json) | `certified.state` is `no`. All four verdicts have mode `computed`. `exercised.value` is true and the other three values are false. The `evidence` array pins the report, exercise census, execution receipt, and closure ledger by SHA-256. |
| [`conformance/detail/us-tariff-schedule.json`](https://github.com/TheAxiomFoundation/axiom-oracles/blob/68ebb9cd7a4270ae9d7ad06b53a5e6680536468c/conformance/detail/us-tariff-schedule.json) | `scope` records 9,913,304 quotient cells out of 68,417,040 full-universe interval-cells, with 1,150,452 compared on authority components only. `summary.unexplained` is 0. `classification.class_census` has 15 observed classes. `classification.class_attribution` declares 16 classes with receipts, including zero observed units for `s122-unconditional-exempt-lines`. `scope.open.axiom_attributed_open_classes` records `fed-false-family-forced-labor` (1,499,038) and `fed-false-family-brazil` (93,198). The report's `scoreboard` checks unexplained mismatches and engine errors. The certificate's reference leg also checks the 1,592,236 axiom-attributed open units and records `clean: false`. |
| [`conformance/exercise-census.json`](https://github.com/TheAxiomFoundation/axiom-oracles/blob/68ebb9cd7a4270ae9d7ad06b53a5e6680536468c/conformance/exercise-census.json) | `suites.us-tariff-schedule` records an audited bridge with 19,118,619 cases, 15 varied fields, and 15 constant fields. It binds the report and exercise receipt by SHA-256. |
| [`axiom_oracles/bridges/exercise_receipts/us-tariff-schedule.json`](https://github.com/TheAxiomFoundation/axiom-oracles/blob/68ebb9cd7a4270ae9d7ad06b53a5e6680536468c/axiom_oracles/bridges/exercise_receipts/us-tariff-schedule.json) | `cases` is 19,118,619. `evidence_fields` identifies the 15 varied and 15 constant fields, including the constant forced-labor and Brazil entry flags. |
| [`conformance/executable/us-tariff-witness.json`](https://github.com/TheAxiomFoundation/axiom-oracles/blob/68ebb9cd7a4270ae9d7ad06b53a5e6680536468c/conformance/executable/us-tariff-witness.json) | The 101 `compiled_artifacts` rows bind 100 chapter `schedule_statutory_stack` outputs and one witness `us_tariff_duty` output. `execution_scope` records 10 replays of the non-promised witness output `us_tariff_total_ad_valorem_rate` and zero promised-output cases. `engine.provenance` records `sha256-only` identity and `source_build_proven: false`. |
| [`conformance/closure/us-tariff-duty.yaml`](https://github.com/TheAxiomFoundation/axiom-oracles/blob/68ebb9cd7a4270ae9d7ad06b53a5e6680536468c/conformance/closure/us-tariff-duty.yaml) | `computed.instrument_frontier.executable_surface` records 101 separately compiled program/output rows, with `singular_composed_output` and `composition_identity_complete` both false. The frontier records 16 pending seed candidates, four pending discovery channels, and an unknown denominator. `computed.dependency_closure` records 31 open dependencies in that seed-only scope. |
