## Summary

Proves in Lean the written results on [Finch's continuous problem](https://github.com/1337isnot1337/solved-conjectures/tree/f6f9f96f3d29167b9e12d15956e20db5e5ef3382/results/finch-continuous-maximum).

- The integral of 1/f over [1, ∞) is at most 4 for every feasible function f.
- Finch's proposed function is not a maximizer. Every feasible function with his values on [2, 3] can be improved by more than 10⁻⁷.
- His function and his integer sequence agree at infinitely many integers, as he conjectured. The module lists every point above 1 where the function is not real analytic, and proves that the two agree at each of them. One example is the common value 269919540 at 245395.
- The recursion has exactly one solution, and the explicit pieces and the implicit prescription on his first page are correct where the written proof claims them.

The status is **complete** (✅) for the theorems of the written result. No published theorem is assumed. Finch's own part (i) and the rest of his table on page 3 are not formalized. The exact supremum, and whether it is attained, stay open. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f6f9f96f3d29167b9e12d15956e20db5e5ef3382/results/finch-continuous-maximum/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.FinchContinuousMaximum` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
