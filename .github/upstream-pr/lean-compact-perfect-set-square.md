## Summary

Proves in Lean the written results on [differentiable maps of a compact set onto its square](https://github.com/1337isnot1337/solved-conjectures/tree/0c648e68339e55b84d77de940c45733c14b05bb3/results/compact-perfect-set-square). They answer a question of Ciesielski and Jasinski from 2014.

The Cantor set has a continuous map onto its square. The question asks whether a compact perfect set of real numbers can have such a map that is differentiable at every point.

- The answer is no. No compact set with at least two points in a finite-dimensional real normed space has a differentiable map onto its square.
- It is enough that the difference quotients are bounded at each point. The bound may depend on the point.
- Continuity is not enough: every totally disconnected compact perfect subset of the line has a continuous map onto its square.

The status is **complete** (✅). No published theorem is assumed. Some background remarks are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/0c648e68339e55b84d77de940c45733c14b05bb3/results/compact-perfect-set-square/FORMALIZATION.md).

## Difference from the written proof

The written proof uses the fixed point theorem of Kakutani, Fan and Glicksberg, which Mathlib does not have. The Lean proof takes a limit of discrete measures instead and proves the fixed point theorem that it needs, for smooth maps of a simplex. It also replaces the Cantor–Bendixson argument for countable sets.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.CompactPerfectSetSquare` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
