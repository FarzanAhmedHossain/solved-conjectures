## Summary

Partial formalization (🟡) of the result on the [entropy of curves with bounded self-intersection](https://github.com/1337isnot1337/solved-conjectures/tree/7d511c0d50b5d278ca8b18ff9de7a72fdce2aa50/results/geodesic-intersection-entropy), which answers a question of Parlier. **The main theorem is not proved in Lean.**

**Proved about surfaces**

- For closed surfaces, and for surfaces with a compact core and cusps, the exponential growth rates of all three counts are at most one.
- The rate divided by √ε is nonincreasing in ε for each count.
- On closed surfaces, min(1, π√(2qε)) is a lower bound for the rate of geodesics. For ε ≥ 1/(2π²q) the rate of geodesics and of multicurves is exactly this value. Both statements assume two published theorems as explicit hypotheses: Huber's prime geodesic theorem and Lalley's law of large numbers for self-intersections.
- A multicurve of length at most L has o(L) components.

**Proved as separate steps**

- The count of binary words by inversions, the decoding step and the limit over covers.
- The projection lemma in the hyperbolic plane and the bounds for long cusp excursions.
- The cyclic and dihedral quotients, and the limit in the lower bound.

Two further theorems deduce the main formulas from the missing upper and lower bounds.

**Not proved**

- The upper bound π√(2qε) for a surface, so also the exact rate for small budgets.
- Any lower bound for topological types, or for surfaces with ends.
- The theorem on invariant measures.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/7d511c0d50b5d278ca8b18ff9de7a72fdce2aa50/results/geodesic-intersection-entropy/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.GeodesicIntersectionEntropy` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
