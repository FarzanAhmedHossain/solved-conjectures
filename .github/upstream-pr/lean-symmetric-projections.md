## Summary

Formalizes the written proof on [symmetric projections of convex bodies](https://github.com/1337isnot1337/solved-conjectures/tree/92ab90d050a8c75677219d6d552022c83f31475d/results/symmetric-projections), Question 1.1 of Myroshnychenko, Ryabogin and Saroglou. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- For 3 ≤ j < n, a convex body in ℝⁿ is a ball if and only if each of its j-dimensional projections has a complete symmetry.
- For j = 2 there is a counterexample in every dimension n ≥ 3.
- The answer to Question 1.1, and Remarks 2 and 3 at the end of the note.

**Cited results**

- The injectivity of the spherical Radon transform and the constant-width theorem used by the note are proved, for continuous functions. Rademacher's theorem comes from Mathlib.

**Different from the text**

- Integrals over equators are replaced by integrals over the unit ball, and the theorem of Montgomery and Zippin is not used. So the lemmas of the note are not all present in their exact form.

**Not covered**

- Of Remark 1 only the example for j = 2.
- The sentences of the landing page about examples of completely symmetric sets, and the numerical checker.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/92ab90d050a8c75677219d6d552022c83f31475d/results/symmetric-projections/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.SymmetricProjections` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
