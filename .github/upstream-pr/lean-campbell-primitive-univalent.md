## Summary

Proves in Lean the written result on [Campbell's question on primitives of univalent functions](https://github.com/1337isnot1337/solved-conjectures/tree/1dc49c23e6e0e3853b0639a9da9ab5da0c429a02/results/campbell-primitive-univalent), Problem 6.80 of Hayman and Lingham: must the primitive of a univalent function in the unit disc be normal? The answer is no.

- An explicit function, a combination of two principal powers of 1 − z, is analytic, injective and zero-free in the half-plane Re z < 1, and its primitive is not normal in the unit disc.
- The answer stays negative for functions without zeros and for the class S.

The status is **complete** (✅). A function g is called normal when (1 − |z|²)|g′(z)|/(1 + |g(z)|²) is bounded in the disc, as in the written proof. By a theorem of Lehto and Virtanen this is equivalent to the definition by normal families; that equivalence is neither used nor formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1dc49c23e6e0e3853b0639a9da9ab5da0c429a02/results/campbell-primitive-univalent/FORMALIZATION.md).

## Checks

- The module compiles with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.CampbellPrimitiveUnivalent` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
