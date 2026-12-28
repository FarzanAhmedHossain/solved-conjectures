## Summary

Proves in Lean the written results on [Rubel's light open criterion](https://github.com/1337isnot1337/solved-conjectures/tree/733e52a0fb31f883a4ea490e726c81d2cc56c035/results/rubel-light-open-criterion). They answer the sufficiency question in Problem 3.20 of Hayman and Lingham.

The problem asks when a continuous function on ℝⁿ becomes harmonic after a homeomorphism. A proposed criterion is that the function is the first component of a light open mapping of ℝⁿ into ℝⁿ. A mapping is light if all its fibres are totally disconnected.

- For every n ≥ 3 there is an explicit smooth, open mapping of ℝⁿ onto itself with at most two preimages for each point, whose first component fails to be harmonic after any homeomorphism. So the criterion is not sufficient.
- This is a local statement at the origin, and it holds for real analytic functions in place of harmonic functions.

The status is **complete** (✅). No published theorem is assumed. The question of necessity for nonconstant functions is not treated in the written proof either. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/733e52a0fb31f883a4ea490e726c81d2cc56c035/results/rubel-light-open-criterion/FORMALIZATION.md).

## Difference from the written proof

The written proof uses the theorem of Łojasiewicz on the local structure of analytic sets. The Lean proof uses instead that a real analytic function takes only one value at the critical points near a given critical point. This is proved from the beginning, by the Weierstrass division theorem for real analytic functions. The Lean development also proves that harmonic functions in dimension at least three are real analytic.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.RubelLightOpenCriterion` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
