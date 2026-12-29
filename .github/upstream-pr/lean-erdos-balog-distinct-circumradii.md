## Summary

Formalizes the written result on [distinct circumradii](https://github.com/1337isnot1337/solved-conjectures/tree/8c98ea306c3546b7aee818395e506302c95d1a56/results/erdos-balog-distinct-circumradii). The status is **partial** (🟡), because one cited theorem is an explicit hypothesis.

**Hypothesis.** `UnitCircleBound` says that n points in the plane determine o(n²) distinct unit circles through at least three of them. This is the solution of Erdős Problem 104 that the written proof cites.

**Proved from the hypothesis,** for n points on neither a line nor a circle

- **Inverse theorem.** For large n, a set with at most Bn radii is a circle with its center, or lies on a line except for one point or two reflected points. In the second case it has at least n − 5 radii.
- **Minimum.** For large n the least number of distinct circumradii is the minimum over N ≥ n − 1 of ⌈N/2⌉, reduced by one if 3 divides N. The minimizers are exactly the center with n − 1 vertices of a regular polygon of a listed order.
- **Stability.** For large n, fewer than 3(n − 1)/4 − 1 radii force the center and vertices of one regular polygon. The minimum outside this family is proved with its equality cases.

**Proved without the hypothesis**

- The exact number of radii for a center and points of a circle, the table of the minimum, and the results for a fixed number of rotation classes.
- A bound of Szemerédi–Trotter strength for rich lines, in place of the cited bound of Payne and Wood.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/8c98ea306c3546b7aee818395e506302c95d1a56/results/erdos-balog-distinct-circumradii/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosBalogDistinctCircumradii` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
