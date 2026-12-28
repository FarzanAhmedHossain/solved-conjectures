## Summary

Proves in Lean the written results on [reciprocal polynomial approximation on the half-line](https://github.com/1337isnot1337/solved-conjectures/tree/b761fed0a910a693f6da0d4e404a322b1dffc202/results/erdos-reddy-reciprocal-approximation). They answer Problem 2 of Erdős and Reddy (1976).

Let f be entire with nonnegative Taylor coefficients, f(0) > 0 and log f(r) ~ τr^ρ for some ρ, τ > 0. Consider the least uniform error on [0, ∞) in approximating 1/f by 1/P, where P is a real polynomial of degree at most n without zeros there.

- The nth root of the error tends to (1 − √(1−u))/(1 + √(1−u)), where u is the median of the beta distribution with parameters ρ and 1/2.
- So the limit lies strictly between 0 and 1 and depends only on the order, which answers Problem 2.
- The limit is 1/3 for order 1, which includes the exponential function (Schönhage 1973), and 3 − 2√2 for order 1/2.
- The limit is the same if P may have complex coefficients.
- Problem 10: with nonnegative coefficients a larger order gives a larger error for all large n. Without sign conditions this fails.

The status is **complete** (✅). No published theorem is assumed. The literature comparisons in the review are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/b761fed0a910a693f6da0d4e404a322b1dffc202/results/erdos-reddy-reciprocal-approximation/FORMALIZATION.md).

## Difference from the written proof

Complete homogeneous sums replace the contour integral and the mean value theorem for divided differences. The interpolation nodes are exact quantiles.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosReddyReciprocal` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
