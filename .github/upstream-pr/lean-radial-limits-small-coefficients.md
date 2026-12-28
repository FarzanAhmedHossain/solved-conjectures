## Summary

Proves in Lean the written results on [radial limits of power series](https://github.com/1337isnot1337/solved-conjectures/tree/1bbb51f242964f372bca89618defa9d01c388fb6/results/radial-limits-small-coefficients), which answer a question of Ortel and Schneider (Problem 5.78 of Hayman and Lingham).

- Every measurable function on the unit circle, with values in ℂ or in [−∞, ∞], is the radial limit almost everywhere of a power series whose coefficients lie in ℓ^p for every p > 2.
- The coefficients can satisfy Σ|a_n|² ω(|a_n|) < ∞ for any gauge ω that tends to 0 at 0, and the growth of the function can be bounded by any unbounded nondecreasing majorant.
- The lower and upper radial limits of the real and imaginary parts can be prescribed.
- Square summable coefficients are not enough. If such a series has radial limit zero on a set of positive outer measure, then it is zero.

The status is **complete** (✅) for the theorem and its corollaries. No published theorem is assumed. The second half of Remark 2, that the whole sequence of partial sums cannot converge almost everywhere for every function, is not formalized. The written page derives it from cited theorems of Abel and Privalov. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1bbb51f242964f372bca89618defa9d01c388fb6/results/radial-limits-small-coefficients/FORMALIZATION.md).

## Difference from the written proof

The written proof uses Runge's theorem, which Mathlib does not have. The Lean proof moves the poles directly by geometric series.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.RadialLimitsSmallCoefficients` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
