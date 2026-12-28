## Summary

Proves in Lean the written results on [weak diameter colorings of bounded treewidth graphs](https://github.com/1337isnot1337/solved-conjectures/tree/b7d555e527fdd55335513d3e872ae1102d9601b0/results/treewidth-weak-diameter), which answer Problem 28 of the 2026 Barbados workshop.

- Every finite graph of treewidth at most k ≥ 1 has a 2-coloring in which vertices joined by a path of one color are at distance at most 4k² + 3k − 2. A version for infinite graphs with a tree-decomposition is included.
- For graphs with a k-dominated tree-decomposition the bound is 8k² + k − 1.
- For graphs with positive edge lengths there is a version at every scale r with the constant 14k² + 13k. It is also stated with covers, as used for Assouad–Nagata dimension.
- Triangulated grids show that the best bound is at least k − 1. The written pages have k − 2; I did not change them.

The status is **complete** (✅) for the three written theorems, with no published theorem assumed. Two closing remarks, on tree covers and on a one-pass algorithm, are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/b7d555e527fdd55335513d3e872ae1102d9601b0/results/treewidth-weak-diameter/FORMALIZATION.md).

## Differences from the written proof

The weighted theorem is proved without subdividing edges. The form of the Hex theorem used for the lower bound is proved in the module.

## Checks

- The module compiles with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.TreewidthWeakDiameter` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
