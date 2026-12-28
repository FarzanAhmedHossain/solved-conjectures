## Summary

Proves in Lean the written results on [nearest-neighbour graphs in products](https://github.com/1337isnot1337/solved-conjectures/tree/81c4b078dcbe8c9bb7cbc5cb7c1d61a422cc2787/results/nearest-neighbour-product-structure), which answer two questions of Dvořák, Huynh, Joret, Liu and Wood.

- Conjecture 28 is false for every d ≥ 3 and k ≥ 2. For all m and t, some k-nearest-neighbour graphs in dimension d are not contained in H ⊠ ℤ^m for any finite graph H of treewidth at most t. One point set works for every way of breaking ties.
- Open Problem 29 has a negative answer for every d ≥ 3 and k ≥ 2, already for balls with disjoint interiors of which no three have a common point.
- The conjecture is proved for k = 1 and for d = 1.

The status is **complete** (✅) for the theorems proved in the folder. The planar case d = 2 of Conjecture 28 is an earlier theorem of Dujmović, Morin and Wood. It is not formalized. It is an explicit hypothesis of one theorem, `conjecture28_iff`, which collects all cases, and no other theorem uses it. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/81c4b078dcbe8c9bb7cbc5cb7c1d61a422cc2787/results/nearest-neighbour-product-structure/FORMALIZATION.md).

## Facts that are proved instead of cited

The lower bound for the treewidth of grids, the fact that a clique lies in a bag, and the treewidth bound for clique-sums are proved in the module. Mathlib has no tree-decompositions.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.NearestNeighbourProducts` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
