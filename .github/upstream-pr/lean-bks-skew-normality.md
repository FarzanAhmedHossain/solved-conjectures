## Summary

Proves in Lean the written result on the [major index of skew tableaux](https://github.com/1337isnot1337/solved-conjectures/tree/9033cb38f61e014ed1ccef30ee405eb6bca7586e/results/bks-skew-normality), which is Conjecture 8.6 of Billey, Konvalinka and Swanson.

- Take uniform standard tableaux of any sequence of skew shapes. The standardized major index converges in distribution to the standard normal law exactly when the number of cells outside a longest row or column tends to infinity. The shapes may have any number of components.
- If this number is a fixed m ≥ 1 and the size tends to infinity, the limit is the standardized sum of m independent uniform variables.
- The skew Schur expansion, Greene's theorem for the random straight shape, the bound for the variance of its content sum and the comparison of long lines are proved.

The status is **complete** (✅). No published theorem is assumed. Convergence in distribution is stated as convergence of distribution functions at every point.

The hook formula for straight shapes and one estimate are adapted from `integrations/mission-proofs/uniform_bound.lean` by Jaaaayden, under the Apache License 2.0. Both files keep the notice and say what was changed.

A few intermediate formulas of the written notes are replaced by others. The page lists them. The finite checks in `check_skew.py` are not part of the Lean proof. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9033cb38f61e014ed1ccef30ee405eb6bca7586e/results/bks-skew-normality/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BksSkewNormality` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
