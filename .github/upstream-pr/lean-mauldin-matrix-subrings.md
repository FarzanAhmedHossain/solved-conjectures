## Summary

Formalizes the written solution of [Mauldin's problem on dimensions of matrix rings](https://github.com/1337isnot1337/solved-conjectures/tree/a16364cb9c588072ea7273440b69445932d0df37/results/mauldin-matrix-subrings). The status is **partial** (🟡), because one published theorem is an explicit hypothesis.

**Proved from the hypothesis**

- **Classification.** The Hausdorff dimensions of Borel subrings of the real two-by-two matrices are exactly the numbers in [0,1] together with 2, 3 and 4. The same holds for analytic subrings, and with or without an identity.
- **Gap.** An analytic subring of ℝ^m with coordinatewise operations has dimension zero or at least one.

**Proved without the hypothesis**

- Borel subrings of every dimension in [0,1] and of dimensions 2, 3 and 4 exist.
- Above dimension two only 3 and 4 occur.
- Frostman's lemma for analytic sets, the theorems of Edgar and Miller on subrings of ℝ and ℂ, the theorem of Erdős and Volkmann on subgroups of every dimension, and the formula for products with a line.

**Assumed**

- `ODSTheorem`: Theorem 1.5 of Orponen, de Saxcé and Shmerkin on the Fourier decay of multiplicative convolutions, in the generality of the source. The page explains the one place where the condition on the smoothing kernel is worded differently.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a16364cb9c588072ea7273440b69445932d0df37/results/mauldin-matrix-subrings/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.MauldinMatrixSubrings` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
