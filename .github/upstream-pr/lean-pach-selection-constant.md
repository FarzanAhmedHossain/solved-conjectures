## Summary

Proves in Lean the written results on [Pach's selection constant](https://github.com/1337isnot1337/solved-conjectures/tree/2df8fc91c7e2d4f63a5aec6db057b65985fec86f/results/pach-selection-constant).

Let c_d be the largest c such that every d+1 sets of n points in ℝᵈ have subsets of at least cn points for which all simplices with one vertex in each subset share a point.

- For every d ≥ 1 there is an explicit lower bound, which gives c_d ≥ exp(−(2+o(1)) d ln d).
- c_d ≤ exp(−(1/2−o(1)) d ln d). This is a known theorem of Karasev, Kynčl, Paták, Patáková and Tancer.
- So ln(1/c_d) = Θ(d ln d), and all limit points of ln(1/c_d)/(d ln d) lie in [1/2, 2].
- The version for probability measures, the lemma on cyclic products of matrix entries and the remark on diagonal scaling are proved too.

The status is **complete** (✅). No published theorem is assumed. An equivalent form of Forster's theorem and the upper bound are proved here. The upper bound has a new proof with Gaussian measures of cones and the Prékopa–Leindler inequality. The bound of Gurvits comes from the existing module BapatGurvitsStability.

The historical remarks are not formalized. The constant in the exponent stays open. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/2df8fc91c7e2d4f63a5aec6db057b65985fec86f/results/pach-selection-constant/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PachSelectionConstant` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
