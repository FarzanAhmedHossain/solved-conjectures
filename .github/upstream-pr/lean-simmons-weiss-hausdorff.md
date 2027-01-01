## Summary

Formalizes the written answer to the [question of Simmons and Weiss](https://github.com/1337isnot1337/solved-conjectures/tree/2d5d7dcc491ac93fb22cdf3651b57072ff3a84ee/results/simmons-weiss-hausdorff). The status is **partial** (🟡): one published theorem is assumed.

**Assumed, as an explicit hypothesis**

- Corollary 1.2(b) of Benoist and Quint (Annals of Mathematics, 2011), stated for SL_d(ℝ): an infinite closed set invariant under a Zariski dense subsemigroup is the whole quotient by the lattice.

**Proved from it**

- For N ≥ 2 and irrational θ, the badly approximable points of θ + F_N have natural Hausdorff measure zero.
- The same for images under Möbius maps that are not projectively rational, and for laws with uniform branching.

**Proved with no assumption**

- The Hausdorff measure of F_N at its dimension is positive and finite.
- SL₂(ℤ) is a lattice, the block semigroup is Zariski dense, and the Mahler criterion that is used.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/2d5d7dcc491ac93fb22cdf3651b57072ff3a84ee/results/simmons-weiss-hausdorff/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.SimmonsWeissHausdorff` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
