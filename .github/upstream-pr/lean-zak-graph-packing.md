## Summary

Proves in Lean the two written papers on [Żak's graph packing conjecture for large orders](https://github.com/1337isnot1337/solved-conjectures/tree/9c622b718465280ddca359c601a6edb959d1f0d0/results/zak-graph-packing). Let G and H be graphs of order n, and let M be the larger of their maximum degrees. All statements are for sufficiently large n.

- **Mixed theorem.** If M ≤ n − 2 and e(G) + e(H) + M ≤ 3n − 7, the graphs pack. At 3n − 6 the only failure is the pair in which each graph is a triangle and a star on n − 3 vertices.
- **Size theorem.** If M ≤ (1 − γ)n, then e(G) + e(H) ≤ 3n − 9 suffices, and all failures at 3n − 8 are classified.
- **Square theorem.** If M = n − s ≤ n − 2 and e(G) + e(H) ≤ (3 − ε)n, a pair that does not pack has at least 2(n − s) + (s − 1)√s edges. The equality case is included.
- **Self-packing.** If e(F) + Δ(F) ≤ 2n − 7, then F packs with itself. At 2n − 6 the only failure is a star with two disjoint copies of K₄.
- The known counterexample of order twelve to the bound for all orders is also checked.

The status is **complete** (✅). No published theorem is assumed. The thresholds on n are existential, as in the written proofs. The large-order form of the Bollobás–Eldridge size theorem is proved here. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9c622b718465280ddca359c601a6edb959d1f0d0/results/zak-graph-packing/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ZakGraphPacking` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
