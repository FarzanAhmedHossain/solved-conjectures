## Summary

Proves in Lean the written results on [triple expansions of edge-critical trees](https://github.com/1337isnot1337/solved-conjectures/tree/3d940ec17050c22ff5fdb835fe08f66ddf3ca444/results/edge-critical-tree-triples). They answer a question of Liu, Song and Yuan. For a tree T, the expansion T³ adds a new vertex to every edge, and σ(T) is the crosscut number.

- **Counterexample.** For a tree on 14 vertices with a critical edge and τ = σ = 3, the maximum number of triples without a copy of T³ is at least C(n,3) − C(n−2,3) + 3(n−20) for every n ≥ 21. The formula proposed in the question therefore fails.
- **Exact maximum.** For all large n this maximum is n² − 41, and the extremal system is unique up to a permutation of the vertices.
- **Stability.** For every tree with τ = σ = t + 1 and t ≥ 1, near-extremal triple systems are nearly covered by t vertices. The analogous statement is proved for graphs with many triangles.
- **Eventual formulas.** If the tree also has a critical edge, then for all large n the first maximum is (t/2)n² + αn + β. The triangle version is (t/4)n² + γn plus a constant that depends on the parity of n.

The status is **complete** (✅). No published theorem is assumed. The thresholds for large n are existential, and some intermediate steps are organized differently from the written proofs. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/3d940ec17050c22ff5fdb835fe08f66ddf3ca444/results/edge-critical-tree-triples/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.EdgeCriticalTreeTriples` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
