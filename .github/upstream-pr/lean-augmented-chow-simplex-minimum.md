## Summary

Partial formalization (🟡) of the [simplex conjecture of Faustini, Ferroni and Piazza](https://github.com/1337isnot1337/solved-conjectures/tree/718d093df3252e810c298a6d5d41dec060d832ba/results/augmented-chow-simplex-minimum). **The conjecture is derived in Lean from one published theorem that is an explicit hypothesis:** `KaruRHL`, Theorem 1.1 of Karu's "Relative hard Lefschetz theorem for fans" (arXiv:1710.06468), in its consequence for the dimensions of the graded spaces. The passage from Karu's decomposition of sheaves to this polynomial identity is part of the hypothesis.

**Proved from this hypothesis**, for convex polytopes of every dimension

- Theorem A: the comparison of a polytope with the pyramid over a vertex figure and with the simplex, for all liftings of toric g-numbers, and its polar form.
- Corollary B: the simplex minimises every γ-coefficient of the left and right augmented Chow polynomials. These coefficients are nonnegative.
- The simplex minimises every coefficient of the cd-index (Billera and Ehrenborg).
- The toric g-numbers of a polytope are nonnegative (Karu's earlier theorem).

**Proved without hypotheses**

- Ehrenborg's lifting theorem for the cd-index, with its statement on line shellings.
- The table of γ-coefficients for the simplices of dimension 2 to 5.
- The cd-index, toric g-polynomials and Chow functions agree with their usual definitions, and the face lattice of a polytope is Eulerian.

**Not covered**

- A proof of Karu's theorem.
- The remark that cd-indices of polytopes span all cd-polynomials, and the tests in `check_simplex.py` apart from the table.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/718d093df3252e810c298a6d5d41dec060d832ba/results/augmented-chow-simplex-minimum/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.AugmentedChowSimplexMinimum` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
