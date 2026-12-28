## Summary

Proves in Lean the written results on [tree-partitions of graphs with given pathwidth](https://github.com/1337isnot1337/solved-conjectures/tree/ab1a5956d8d7c38efc5de34d6b5c419d8efd3f79/results/tree-partitions-pathwidth). They answer an open problem of Wood.

A tree-partition of a graph assigns its vertices to the nodes of a tree so that adjacent vertices lie at the same node or at adjacent nodes. Its width is the largest number of vertices at a node. The problem asks for functions f and g with f(k, d) = o(k²d) such that every graph with pathwidth k and maximum degree d has a tree-partition of width at most f(k, d) whose tree has pathwidth at most g(k).

- The answer is yes, with width 74·d·(k + 1) for d ≥ 1 and pathwidth (k + 1)(1 + log₂(k + 2)) of the tree.
- The order kd is best possible: for all k, d ≥ 3 there is a graph with pathwidth k and maximum degree d for which every tree-partition has width at least kd/96.
- A tree of pathwidth at most 2k + 1 is possible with width 74(d + log* k + 3)(k + 1) for k, d ≥ 1.

The status is **complete** (✅). No published theorem is assumed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/ab1a5956d8d7c38efc5de34d6b5c419d8efd3f79/results/tree-partitions-pathwidth/FORMALIZATION.md).

## Difference from the written proof

The lower bound uses a different graph, without expanders. So the lemma and the proposition on the expander graph in the written proof are not formalized.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.TreePartitionsPathwidth` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
