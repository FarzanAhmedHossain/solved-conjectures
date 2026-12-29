## Summary

Formalizes the written result on [normal continued fractions with low digit complexity](https://github.com/1337isnot1337/solved-conjectures/tree/483e79bb930fe7b54302f3fd721f5845be28fdf5/results/queffelec-continued-fraction-normal), which answers a question of Queffélec (Problem 10.50 in Bugeaud's book). The status is **partial** (🟡), because one sentence of the main theorem has no Lean proof.

Fix a base b ≥ 2. Let p(n) be the number of different blocks of length n in the base-b digits of x.

**Proved**

- **Construction.** For every θ in [2, 5/2] and every monotone unbounded function A there are continuum many Liouville numbers x that are continued fraction normal, have only the digits 0 and 1, and have at most A(M) ones among the first M digits for large M. The limit points of p(n)/n are exactly the interval [1, θ].
- **Sharp bound.** If the gaps between ones tend to infinity and drop by unbounded factors, the upper limit of p(n)/n is at least 2.
- **Lower bound.** If x is continued fraction normal and some word occurs to arbitrarily high powers in its digits, then p(n) − 3n/2 is unbounded above.
- The word lemma and the corollary of the lower-bound text.

No published theorem is assumed. Almost everywhere normality is proved from a maximal inequality and the ergodicity of the continued fraction map. Direct counts replace the theorem of Ormes and Pavlov, and a special case replaces the theorem of Vandehey.

**Not proved**

- That one such number is computable when θ and A are computable. The Lean construction takes one length from an existence proof, so it gives no algorithm.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/483e79bb930fe7b54302f3fd721f5845be28fdf5/results/queffelec-continued-fraction-normal/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.QueffelecContinuedFractionNormal` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
