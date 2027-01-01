## Summary

Completes the formalization of the written proof on [common graph decompositions](https://github.com/1337isnot1337/solved-conjectures/tree/40b99aa063217d4b6d9eb8c64fab1bf93c609e63/results/chung-erdos-graham-ulam-decompositions). The status moves from partial to **complete** (✅): no published theorem is assumed.

The modules in `UlamDecompositions` already prove the lower bounds and the upper bound for small edge counts. They are kept unchanged. The new modules prove the upper bounds over all edge counts, which were missing.

**Proved**

- For large n, the maximum for two graphs with equally many edges is ⌊(2n−1)/3⌋.
- For large n, the maximum for the whole family, and for each fixed number k ≥ 3 of graphs, is ⌊(3n−1−√(n−1))/4⌋.
- Both maxima are attained with n−1 edges.
- The steps of Sections 2 to 9 and the comparison with the printed estimates in Section 10.

**Differences from the text**

- For a linear number of edges the written proof argues by contradiction along a subsequence. The Lean proof uses compactness of the range of ratios.

**Not claimed**

- The thresholds on n are not computed, and small orders are not treated.
- The computation in the review for the example in Graham's 1987 figure is not formalized.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/40b99aa063217d4b6d9eb8c64fab1bf93c609e63/results/chung-erdos-graham-ulam-decompositions/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.CommonDecompositions` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). The only earlier proof is the partial one in `UlamDecompositions`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
