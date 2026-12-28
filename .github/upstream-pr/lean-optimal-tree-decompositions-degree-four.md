## Summary

Proves in Lean the written results on [optimal tree-decompositions for maximum degree four](https://github.com/1337isnot1337/solved-conjectures/tree/51321e4451e13d1d84035e942a49621ba9d1d911/results/optimal-tree-decompositions-degree-four), Problem 1 of Hendrey and Wood.

- Every finite graph of maximum degree at most 4 has a tree-decomposition of minimum width in which every bag induces a subgraph of treewidth at most 4.
- The constant 4 is best possible, by the complete graph on five vertices.
- The two lemmas of the written proof and its first remark, on intersections of adjacent bags, are also proved.

The status is **complete** (✅), with no published theorem assumed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/51321e4451e13d1d84035e942a49621ba9d1d911/results/optimal-tree-decompositions-degree-four/FORMALIZATION.md).

## Definitions and one different step

Mathlib has no tree-decompositions or treewidth, so the module defines them for finite graphs. The written proof excludes a K₄ minor to bound a treewidth by two. The Lean proof builds the tree-decomposition directly by removing vertices with at most two neighbours.

## Checks

- The module compiles with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.OptimalTreeDecompositions` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
