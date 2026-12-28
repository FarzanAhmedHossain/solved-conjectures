## Summary

Proves in Lean the written answer to [Fremlin's Problem 375Z](https://github.com/1337isnot1337/solved-conjectures/tree/fccc5301095a71cede10a9f742d27a451ea9ae55/results/positive-operator-range-not-order-closed). The problem asks whether every positive linear operator on L⁰ of the regular open algebra of the line has an order-closed range.

- The answer is no. For an irrational rotation φ of the circle, the operator f ↦ f + f∘φ is positive and order-continuous, every nonnegative function is the supremum of an increasing sequence in its range, and the range is not the whole space.
- The example is moved to the line, and the final theorem uses Fremlin's own definition of L⁰ and of its order and linear structure.
- The identification of that space with functions with the Baire property modulo meager sets is proved, not assumed.

The status is **complete** (✅) for the written theorem, with no published theorem assumed. The closing remark on measure algebras is background and is not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/fccc5301095a71cede10a9f742d27a451ea9ae55/results/positive-operator-range-not-order-closed/FORMALIZATION.md).

## Difference from the written proof

The passage from the line to the circle is made on the functions instead of on the regular open algebras.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PositiveOperatorRange` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
