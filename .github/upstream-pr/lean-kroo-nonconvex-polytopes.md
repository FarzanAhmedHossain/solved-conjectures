## Summary

Proves in Lean the written results on [homogeneous approximation on polytopes that are not convex](https://github.com/1337isnot1337/solved-conjectures/tree/0fb090ea1758c9e761dc5fc2c04b23390958ffea/results/kroo-nonconvex-polytopes). They answer Problem 6 in the 2023 survey of A. Kroó.

For a symmetric star-like polytope K, let Z(K) be the set of boundary points at which all uniform limits of sums of homogeneous polynomials of degrees n and n + 1 vanish. The problem asks whether Z(K) is always the union of the inner facets when K is not convex.

- The answer is no in every dimension d ≥ 2. The example is a box with a shallow dent in two opposite faces, and the centre of the dent is not in Z(K).
- Z(K) contains a neighbourhood in the boundary of every point where exactly two facets meet at an inward angle.
- Such points exist on every polytope of this kind that is not convex. So Z(K) is never contained in a finite union of affine subspaces of dimension at most d − 2.

The status is **complete** (✅). No published theorem is assumed. An inner facet is any facet that is not contained in the boundary of the convex hull, as in the source. Three background facts that the text cites from Kroó are not formalized and not used. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/0fb090ea1758c9e761dc5fc2c04b23390958ffea/results/kroo-nonconvex-polytopes/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.KrooNonconvexPolytopes` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
