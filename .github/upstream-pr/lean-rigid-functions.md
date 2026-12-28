## Summary

Proves in Lean the written results on [continuous rigid functions](https://github.com/1337isnot1337/solved-conjectures/tree/c90717c4663f0793e899e4e91f324bd4d65a8109/results/rigid-functions). They answer questions of Balka and Elekes for every number n of variables.

A function f on ℝⁿ is vertically rigid if the graph of c·f is isometric to the graph of f for every c > 0. It is horizontally rigid if the same holds for the graph of f(cx).

- Up to an isometry of ℝⁿ, the continuous vertically rigid functions are the affine functions, κ + exp(ks)·G(exp(sB)v) and κ + βy + exp(ks)·G(exp(sB)v), with k ≠ 0, G continuous and B skew-symmetric.
- The continuous horizontally rigid functions are exactly the affine functions.
- In both cases rigidity for an uncountable set of positive factors is enough. For vertical rigidity an example shows that a countable infinite set need not be.
- For n ≤ 2 the matrix B is not needed. For n = 3 it is needed, by an explicit example.

The status is **complete** (✅). No published theorem is assumed. Some steps differ from the written proof. For example, a Gaussian volume replaces moments and invariant polynomials, and a direct construction of a one-parameter group replaces the closed subgroup theorem. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/c90717c4663f0793e899e4e91f324bd4d65a8109/results/rigid-functions/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.RigidFunctions` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
