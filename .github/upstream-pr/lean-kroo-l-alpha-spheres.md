## Summary

Proves in Lean the written result on [homogeneous approximation on spheres with an irrational exponent](https://github.com/1337isnot1337/solved-conjectures/tree/01a01d693a4861c1436027fed3508943fcc138c4/results/kroo-l-alpha-spheres). It answers Problem 5 in the 2023 survey of A. Kroó.

Let 0 < α < 1, and let S be the set |x₁|^α + … + |x_d|^α = 1. Consider the uniform limits on S of sums of homogeneous polynomials of degrees n and n + 1, as n → ∞.

- The limits are exactly the continuous functions on S that vanish at all points with a zero coordinate.
- This holds for every real α between 0 and 1 and in every dimension. The problem asks for irrational α and d > 2.
- Kroó's general description of the limits, which the written proof quotes, is proved here for every compact set.

The status is **complete** (✅). No published theorem is assumed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/01a01d693a4861c1436027fed3508943fcc138c4/results/kroo-l-alpha-spheres/FORMALIZATION.md).

## Difference from the written proof

The written proof shows that one explicit sequence of polynomials converges to a given function. That convergence is not formalized. The Lean proof constructs one limit that is positive off the coordinate hyperplanes, by induction on the dimension, and gets the other functions from the Stone–Weierstrass theorem. The Schwarz lemma replaces Montel's theorem.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.KrooLAlphaSpheres` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
