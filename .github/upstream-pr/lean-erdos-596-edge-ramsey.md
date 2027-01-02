## Summary

Partial formalization (🟡) of the [results on finite and countable edge colors for Erdős 596](https://github.com/1337isnot1337/solved-conjectures/tree/1379e3c0cab32962884eadb1691b2d097b6a7a19/results/erdos-596-edge-ramsey). **One published theorem is an explicit hypothesis:** `GirthRamseyTheorem`, the girth Ramsey theorem of Reiher and Rödl for finite graphs and finitely many colors. It is used only for one direction of the triangle classification.

**Proved without hypotheses**

- `clique_pair_not_exceptional`: no pair of finite cliques with target size at least two is exceptional. `forced_clique` gives, for every infinite palette, a graph without K_(r+1) that forces a monochromatic K_r.
- `last_forward_edges` and `forced_cone`: the last-edge theorem, and cones over finite nonbipartite targets.
- `forced_join_shift` and `forced_odd_wheel`: joins of cliques with finite subgraphs of shift graphs, and odd wheels.
- `exists_split_host` and `exists_host_avoiding`: triangle Ramsey graphs for every infinite palette whose small subgraphs have three-colorable split graphs, and the graphs they can avoid.
- `countable_criterion`: for finite F with connected nonempty links, the countable conclusion for the triangle holds exactly when χ(F) > 3.
- `star_host` and `star_clique_test`: the star reduction and its exact test for cliques.
- The Erdős–Rado theorem for pairs, in the form that the argument needs.

**Proved from the hypothesis**

- `finite_criterion`: the finite premise for the triangle holds exactly when F has treewidth at least 3.
- `exceptional_triangle_iff`: the classification for triangle targets when the nonempty links of F are connected.

**Not covered**

- A proof of the girth Ramsey theorem.
- The remark on the cycle space of the square of a cycle.
- The general classification, which stays open.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1379e3c0cab32962884eadb1691b2d097b6a7a19/results/erdos-596-edge-ramsey/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.Erdos596EdgeRamsey` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems. The treewidth function comes from the merged module `NearestNeighbourProducts.Treewidth`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
