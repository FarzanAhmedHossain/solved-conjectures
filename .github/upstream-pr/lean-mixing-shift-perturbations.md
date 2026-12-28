## Summary

Proves in Lean the written results on [mixing perturbations of the identity by weighted shifts](https://github.com/1337isnot1337/solved-conjectures/tree/ab655cdccfa95d4a214d02ca28d4087b46eaa7dd/results/mixing-shift-perturbations). They answer Question 5.9 of Li and Liao.

Let B_w be the bilateral backward shift with weights w that tend to 0 in both directions. The question asks whether the mixing operators are dense among all operators I + B_w on ℓᵖ(ℤ) for 1 < p < ∞.

- The answer is yes, for all 1 ≤ p < ∞ and also on c₀(ℤ).
- Near every weight sequence there is one that gives a mixing operator on c₀(ℤ) and on all these ℓᵖ(ℤ) at the same time.
- If the weights are bounded and non-zero, and each weight far enough to the left is below a positive bound that depends only on the weights to its right, then I + B_w is mixing.
- So the topologically ergodic and the mildly mixing operators are dense as well.

The status is **complete** (✅). No published theorem is assumed. The remarks quote two results of other authors, on meagerness and on symmetric weights, which are not formalized and not used. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/ab655cdccfa95d4a214d02ca28d4087b46eaa7dd/results/mixing-shift-perturbations/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.MixingShiftPerturbations` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
