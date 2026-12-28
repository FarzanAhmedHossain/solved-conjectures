## Summary

Proves in Lean the written results on [fractionally tree-α-fragile graph classes](https://github.com/1337isnot1337/solved-conjectures/tree/f0b2f37cf0404f2c59c2eab0b292c853a045c7de/results/tree-alpha-fragile-independence-degeneracy). They prove Conjecture 1.4 of Dallard, Milanič, Munaro and Yang and answer Question 7.3 of the same paper.

- Every fractionally tree-α-fragile graph class has bounded independence degeneracy. The bound is 6k(k + 1) with k = max(1, f(3)).
- If β > 1/2 and a finite graph has a β-general cover by sets of tree-independence number at most k, its independence degeneracy is at most 2k(k + 1)/(2β − 1). For β = 1/2 there is no such bound.
- The largest clique cover degeneracy of a g-map graph lies between 2 + ⌊√(2g)⌋ and 8 + √(8g).
- Every g-map graph with n ≥ 1 vertices has a clique-based separator of at most 97√((g + 1)n) cliques.

The status is **complete** (✅). No published theorem is assumed. The embedding of the complete bipartite graph is constructed, so Ringel's theorem is not needed. Mathlib has no surface embeddings, so the Euler genus is defined combinatorially, by cellular embeddings given as involutions on flags. The separator theorem has a different proof, from a tree-decomposition of the embedded graph. The modules NearestNeighbourProducts and BallTouchingBlowups supply the tree-decompositions. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f0b2f37cf0404f2c59c2eab0b292c853a045c7de/results/tree-alpha-fragile-independence-degeneracy/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.TreeAlphaFragileIndependenceDegeneracy` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
