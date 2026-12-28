## Summary

Proves in Lean the written disproof of [Conjecture 27 of Hendrey and Wood](https://github.com/1337isnot1337/solved-conjectures/tree/fb6d4ec395fa0dc151e3fc435472e60620920b0c/results/product-structure-size-of-h) on the Planar Graph Product Structure Theorem.

The theorem places every planar graph G in a strong product of a planar graph H, a path and a small complete graph. The conjecture says that for some constant c, one can take H with at most b vertices when G has path-partition-width at most b, treewidth at most k and at most kb vertices, with a path on at most k vertices.

- **The conjecture is false, already for trees.** For every m ≥ 2 and b = 4^m there is a tree of path-partition-width at most b such that, for every c, every planar H in a product with K_c containing the tree has at least b·log₂(b)/(504c²) vertices. The path may have any length.
- A similar bound holds for every class of graphs H with bounded average degree.
- So the trivial lower bound for the size of H, in terms of the path-partition-width, is not tight up to a constant factor.

The status is **complete** (✅). No published theorem is assumed. Mathlib has no planar graphs, so they are defined here by rotation systems of genus zero, and the bound |E| ≤ 3|V| − 6 is proved from this definition. The equivalence with drawings in the plane is not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/fb6d4ec395fa0dc151e3fc435472e60620920b0c/results/product-structure-size-of-h/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ProductStructureSizeOfH` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
