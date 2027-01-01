## Summary

Partial formalization (🟡) of the theorem on [Bukh's matrix realization problem in every fixed degree](https://github.com/1337isnot1337/solved-conjectures/tree/0c54131d487ab4caaae46e37b2240213f8c45812/results/symmetric-powers-fixed-degree). **The theorem is proved in Lean only in degrees one and two.** For higher degrees it is stated as a definition and not proved. No published theorem is assumed.

**Proved**

- In degree one the exponent 1 suffices, and in degree two the exponent 4. A monic integer quadratic has a power that is the characteristic polynomial of a symmetric integer matrix exactly when its discriminant is nonnegative. These cases are an addition to the written package.
- If some exponent bound holds in a fixed degree, realizability in that degree is equivalent to a search over an explicit finite set of matrices.
- Every entry of a realizing matrix is at most the largest modulus of a root, and all roots are real.
- For irreducible polynomials, realizability is equivalent to being the minimal polynomial of a symmetric integer matrix.
- Separate steps of the written proof: the nilpotent approximation, a 4 × 4 matrix U over the p-adic integers with UᵀU = −I, the form defined by the trace, and two finiteness statements.

**Not proved**

- The theorem in degree three and above. It rests on the effective equidistribution theorem of Einsiedler, Lindenstrauss, Mohammadi and Wieser, and on Hasse–Minkowski over number fields. Neither is available in Mathlib, so they are not stated as hypotheses.
- The local transfer lemma as a whole.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/0c54131d487ab4caaae46e37b2240213f8c45812/results/symmetric-powers-fixed-degree/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.SymmetricPowersFixedDegree` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
