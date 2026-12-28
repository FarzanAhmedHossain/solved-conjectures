## Summary

Proves in Lean the written results on [grids and the weak Lefschetz property](https://github.com/1337isnot1337/solved-conjectures/tree/e25739917250461b07a5806189e2c36d66c7bd4b/results/grid-weak-lefschetz). They prove Conjecture 8.1 of Favacchio and Migliore.

Take an a × b grid of points on a smooth quadric in projective three-space, over a field of characteristic zero. Each point has a dual linear form in four variables. The d-th powers of these forms generate an ideal, and the question is whether multiplication by a general linear form has maximal rank in every degree of the quotient. This is the weak Lefschetz property.

- If 2 ≤ a < b and d ≥ a, the property fails. In fact it fails for every linear form, not only for a general one.
- For 2 ≤ a ≤ b the property holds exactly when d ≤ a − 1, or when a = b and a − 1 divides d.
- The kernels of the multiplication maps have an explicit lower bound for their total dimension, with equality for square grids.

The status is **complete** (✅). No published theorem is assumed. The cases that the written proof cites from the paper of Favacchio and Migliore are proved here as well. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e25739917250461b07a5806189e2c36d66c7bd4b/results/grid-weak-lefschetz/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.GridWeakLefschetz` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
