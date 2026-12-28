## Summary

Proves in Lean the written results on [Schwarzian and pre-Schwarzian convergence](https://github.com/1337isnot1337/solved-conjectures/tree/abf8ebfadf523dee41229219b2b8611dbd3533bd/results/becker-schwarzian-convergence). They answer a question of Becker, Problem 6.68 in the collection of Hayman and Lingham.

Let f and f_n be univalent in |z| > 1 with f(z) = z + b₀ + b₁/z + ⋯. Suppose that the Schwarzian derivatives of the f_n converge to that of f in the norm with weight (|z|² − 1)². The question asks whether f_n″/f_n′ then converges to f″/f′ in the norm with weight |z|² − 1.

- The answer is no. For explicit functions the first distance is at most 8π²/n², while the lower limit of the second is at least 2/π.
- Every f_n in the example extends to a quasiconformal map of the plane and of the sphere.
- The limit f has no such extension, and its image is the complement of two closed discs that touch.

The status is **complete** (✅). No published theorem is assumed. Quasiconformal maps are defined by the metric definition. The remarks on known theorems of other authors are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/abf8ebfadf523dee41229219b2b8611dbd3533bd/results/becker-schwarzian-convergence/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BeckerSchwarzianConvergence` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
