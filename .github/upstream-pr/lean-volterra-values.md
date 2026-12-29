## Summary

Formalizes the written proof on [Volterra values of holomorphic operator functions](https://github.com/1337isnot1337/solved-conjectures/tree/6e48bd80be7d0fc50f1684030ebbcc165e8193ff/results/volterra-values). The status is **partial** (🟡), because one implication for several parameters rests on three published theorems that are explicit hypotheses.

**Proved without assumptions**

- White's question has a negative answer: some entire family of compact operators on ℓ² is quasinilpotent exactly at 0 and at the points 1/n. The set can also be compact and uncountable.
- On a connected open set of the plane, the sets of Volterra points are exactly the relatively closed polar sets and the whole domain.
- Problems F and G of Baribeau and Ransford are answered.
- For any number of parameters, zero-free sets of entire families give Volterra sets, and a Volterra set that is not the whole domain is the −∞ set of a plurisubharmonic function.
- Some closed pluripolar set in the bidisc is not a zero-free set in the sense of Corollary 3.
- The elementary construction for one sequence.

**Proved from the hypotheses**

- The remaining implication of the characterization on pseudoconvex domains in several variables, and the first part of Corollary 3 there.

**Assumed**, all from Hörmander's book on several complex variables

- `HullTheorem` (Theorem 4.3.4, the direction that is used), `OkaWeil` (Theorem 4.3.2) and `CousinOne` (Theorem 5.5.1 for two open sets).

**Not covered**

- Remark 1, which rests on another theorem of White, and Remark 3 on Stein manifolds.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/6e48bd80be7d0fc50f1684030ebbcc165e8193ff/results/volterra-values/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.VolterraValues` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
