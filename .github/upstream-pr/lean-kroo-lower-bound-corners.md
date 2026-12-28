## Summary

Proves in Lean the written results on [homogeneous approximation at corners](https://github.com/1337isnot1337/solved-conjectures/tree/a2183effe6f70d6a296157ea1fb2c964e6171d9f/results/kroo-lower-bound-corners). They confirm Problems 3 and 4 of Kroó's 2023 survey.

- Let K = −K be a convex body with a boundary point that has two different supporting hyperplanes. Then the constant 1 is at uniform distance at least c/log n on the boundary of K from every sum g + h of homogeneous polynomials of degrees n and n+1.
- This covers every symmetric convex polytope with nonempty interior in dimension at least two (Problem 4).
- It covers the square |x| + |y| = 1 (Problem 3).

The status is **complete** (✅). No published theorem is assumed. As in the written result, nothing is proved about whether the order 1/log n is attained. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a2183effe6f70d6a296157ea1fb2c964e6171d9f/results/kroo-lower-bound-corners/FORMALIZATION.md).

## Difference from the written proof

The written proof bounds a polynomial near the corner with Jensen's inequality in a half-plane. The Lean proof divides by an explicit function without zeros and uses the maximum principle. The Jensen estimate itself, formula (5), is not formalized.

## Checks

- The module compiles with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.KrooCornerLowerBound` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
