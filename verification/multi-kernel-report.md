# Independent Multi-Kernel Verification Report — JSP-000364

## Summary

At immutable Proof Commit A **`c3394198e3e713d26414ed6ffff0c052b638210e`** (`https://github.com/haoruilee/jsp-000364-lean`, release [`v1.0.0-proof`](https://github.com/haoruilee/jsp-000364-lean/releases/tag/v1.0.0-proof)), the exported transitive proof cone for `JSP000364.Main` was independently typechecked and accepted by **three distinct Lean 4 kernels** under the three standard Lean axioms `["propext", "Classical.choice", "Quot.sound"]` only:

1. **Lean 4 kernel (`leanprover/lean4:v4.36.0`)**: clean-source build + `lake env lean --trust=0 -DwarningAsError=true` + `lake exe axioms` + `skills/lean-verify/scripts/audit.py` (`exit 0`, `standard_axioms_only`).
2. **`con-ron --verified`** (independent formally verified Rust kernel bundled with Lean `v4.36.0` and used as Palomar Registry's mandatory second kernel): **`con-ron: accepted 77521 declarations (--verified)`** (`exit 0`, `25.5s`).
3. **`nanoda_bin 0.4.17`** (independent Rust kernel with `unpermitted_axiom_hard_error: true`, `permitted_axioms: ["propext", "Classical.choice", "Quot.sound"]`): **`Checked 79900 declarations with no typechecker errors, 1 pretty printer errors: [`** (`exit 0`, `46.6s`).

*(Note: this report is committed on `main` after Proof Commit A `c3394198e3e713d26414ed6ffff0c052b638210e`; zero proof, manifest, or build files have changed since `c3394198e3e713d26414ed6ffff0c052b638210e`.)*

## Audited Target Declarations

- `Erdos449.erdos_449`
- `Erdos449.erdos_449.variants.positive_density`
- `JSP000364.exists_hasPosDensity_subset_closeDivisorPairCount_gt`
- `JSP000364.erdos_449_symmetric`

## Export Provenance & Reproduction Commands

- **Proof Commit A**: `c3394198e3e713d26414ed6ffff0c052b638210e`
- **Export command**: `lake env leanexport JSP000364.Main -- Erdos449.erdos_449 Erdos449.erdos_449.variants.positive_density JSP000364.exists_hasPosDensity_subset_closeDivisorPairCount_gt JSP000364.erdos_449_symmetric > /tmp/JSP-000364.ndjson`
- **Export size**: `618.0 MiB`
- **Export SHA-256**: `98b88aaecb352ebf7a814c9cc47f116f7c9da55af736badfce80c5a06df0c7dc`
- **Verification date**: `2026-12-18` (UTC)

### `con-ron --verified`
```bash
con-ron --verified --jobs=8 /tmp/JSP-000364.ndjson
```
Output (`exit 0`, `25.5s`):
```text
con-ron: accepted 77521 declarations (--verified)

con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file)
```

### `nanoda_bin 0.4.17`
```bash
nanoda_bin nanoda_config.json
```
(`permitted_axioms: ["propext", "Classical.choice", "Quot.sound"]`, `unpermitted_axiom_hard_error: true`, `nat_extension: true`, `string_extension: true`)

Output (`exit 0`, `46.6s`):
```text
Checked 79900 declarations with no typechecker errors, 1 pretty printer errors: [
    "Unable to print axioms",
]
```
