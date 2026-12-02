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
| `axiom-oracles` certificate (current `main`) | `68ebb9cd7` | Current `us-tariff-duty` certificate cited by the status callout and Table 2 (updated from initial mint `110b4dd6c` and re-mint `ea88758d2`). |

Abbreviated revisions are recorded exactly as cited by the manuscript. The availability section also notes that the public disposition mirror at the reconciliation pin is stale and is not evidence for the paper’s claims.
