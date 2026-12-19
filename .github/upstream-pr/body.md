## Summary

Partial Lean formalization of [Heinig’s Andrásfai bipartification conjecture](results/heinig-andrasfai-bipartification/), README rank 167. Its README emoji changes from ⬜ to 🟡. The repository’s own argument is formalized in full. The one external input, the published dense-tail theorem of Balogh, Clemen and Lidický (Theorem 1.2(b) of arXiv:2103.14179, a flag-algebra result), enters as the explicit hypothesis `BCLDenseTail`. The written proof imports the same theorem.

**Definitions:**
- `andrasfai k`: the Cayley graph on `ZMod (3k-1)` with connection set the residues $`\equiv1\pmod3`$. `andrasfai_adj_iff` shows the relation is already symmetric, and `andrasfai_two_adj` checks that $`\mathrm{And}_2`$ is the pentagon.
- `BipartizableWithin G D` and `WeightedBipartizableWithin G p D`: some set of edges of size (or weight $`\sum_{uv}p_up_v`$) at most $`D`$ leaves a 2-colourable graph.
- `BCLDenseTail`: every triangle-free graph on $`n\ge n_0`$ vertices with at least $`0.3197\binom n2`$ edges can be made bipartite by deleting at most $`n^2/25`$ edges. Same quantifiers and threshold as the paper.

**Proved ([PROOF.md](results/heinig-andrasfai-bipartification/PROOF.md)):**
- `heinig_conjecture6_of_BCL`: from `BCLDenseTail`, every finite graph with a homomorphism to `andrasfai k`, $`k\ge1`$, can be made bipartite by deleting at most $`n^2/25`$ edges.
- `heinig_conjecture6_weighted_of_BCL`: the same with arbitrary nonnegative real vertex weights and bound $`(\sum p)^2/25`$.
- `heinig_three_cut_alternative`: the unconditional three-cut alternative.
- Along the way: the circle model, the three rotated cuts, the six-mass inequality, the blow-up transfer, rational weights and the passage to real weights.

**Not formalized:** Balogh–Clemen–Lidický Theorem 1.2(b) itself; Heinig’s separate Conjecture 5; the fixed-rank rotation obstruction in FIXED-ROTATIONS.md.

## Checks

- `lake build Conjectures.HeinigAndrasfaiBipartification` succeeds under the default lakefile, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with one new module.
- The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`d1f6b6026`, after #2636). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
