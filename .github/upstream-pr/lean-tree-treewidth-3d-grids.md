## Summary

Formalizes in Lean most of the written result on [tree-decompositions of 3-dimensional grids](https://github.com/1337isnot1337/solved-conjectures/tree/486e5b3dd48ed1fbaca22acdb1ee3c76506b17ce/results/tree-treewidth-3d-grids). It answers Open Problem 4.30 of Liu, Norin and Wood: do triangulated 3-dimensional grids have bounded tree-treewidth? They do not.

Proved without assumptions:

- Every triangulated n×n×n grid has tree-treewidth at least n/2 − 1 and at most 4n − 1.
- The lower bound holds for all triangulations of a product of three connected graphs with at least n vertices each.
- Lemma 1, on images of simply connected subcomplexes in a contractible 2-complex, and Theorem 2, on families of complexes in a graph.
- Graphs of maximum degree 7 have unbounded tree-treewidth. The proof uses a new explicit periodic family, found by computer search and checked by the Lean kernel.

Proved from stated hypotheses:

- The bound n/2 − 1 for the published graphs of maximum degree 7 (Corollary 3). The properties that the written proof quotes for them are hypotheses.

The status is **partial** (🟡) because those published graphs are not constructed in Lean. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/486e5b3dd48ed1fbaca22acdb1ee3c76506b17ce/results/tree-treewidth-3d-grids/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.TreeTreewidthGrids` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
