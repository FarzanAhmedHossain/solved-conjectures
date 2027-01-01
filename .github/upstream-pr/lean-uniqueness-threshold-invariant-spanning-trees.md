## Summary

Formalizes the written answer to [Question 11.31 of Lyons and Peres](https://github.com/1337isnot1337/solved-conjectures/tree/6192f40ea58d6e6d3885c05f8647a09717297d79/results/uniqueness-threshold-invariant-spanning-trees) on Cayley graphs with p_u < 1. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- There is an infinite Cayley graph with p_u < 1 that almost surely has more than one infinite cluster at p_u and still has a random spanning tree whose law is invariant under the group.
- The same holds if the law must be invariant under all automorphisms of the graph.
- Together with the companion example in `MinimalSpanningForests`, which is already on main, neither property in the question implies the other.
- For the graph of the written proof and every large radius: p_u > 1/2, there is a unique infinite cluster exactly for p > p_u, and the free minimal spanning forest is almost surely disconnected.

**Differences from the text**

- The wired uniform spanning forest is replaced by an explicit critical branching process.
- The cited uniqueness theorems are replaced by direct arguments for this graph.
- Planar duality is replaced by the universal properties of free products and amalgams.

**Not covered**

- The remark on the first ℓ²-Betti number and the conjecture of Hutchcroft and Pan.
- The Python check.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/6192f40ea58d6e6d3885c05f8647a09717297d79/results/uniqueness-threshold-invariant-spanning-trees/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.UniquenessThresholdSpanningTrees` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
