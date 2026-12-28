## Summary

Proves in Lean the written results on [splitting combinatorially rich and PP-rich sets](https://github.com/1337isnot1337/solved-conjectures/tree/1dc0537d65bbda2d1f375e3ff94d5109bd7bf4d1/results/splitting-rich-sets). They answer Questions 3.3, 5.8 and 5.9 of Zhang.

A set A in a commutative semigroup is combinatorially rich (CR) if the following holds for every k. For every array of elements with k columns and enough rows there are an element a and a nonempty set of rows such that, in each column, a plus the sum over these rows lies in A.

- In an infinite commutative semigroup, the maximum number of disjoint CR subsets of a CR set equals the least number of points whose removal destroys the CR property. Both are attained, also at singular cardinals and without cancellation.
- **Question 3.3** asks for as many disjoint CR subsets as the semigroup has elements, and for almost disjoint families. Both assertions hold with cancellation. Both fail in general, for every cardinality above the continuum.
- **Questions 5.8 and 5.9** have positive answers. In every finite colouring of a PP-rich set one colour class is PP-rich. A PP-rich set also splits into as many disjoint PP-rich sets as the semigroup has elements.

The status is **complete** (✅). No published theorem is assumed. The proof uses the polynomial van der Waerden theorem that is already proved in this repository, in `PolynomialJSets/VanDerWaerden.lean`. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1dc0537d65bbda2d1f375e3ff94d5109bd7bf4d1/results/splitting-rich-sets/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.SplittingRichSets` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
