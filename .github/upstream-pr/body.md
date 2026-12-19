## Summary

Partial Lean formalization of [Yan–Peng’s sparse hypergraph conjecture](results/yan-peng-sparse-perfection/), README rank 10. Its README emoji changes from ⬜ to 🟡. The main theorem and Yan and Peng’s Conjecture 1.12 are formalized in full. The optimality of the exponent and the extension theorem are not.

**Definitions ([`Basic.lean`](lean/Conjectures/YanPengSparsePerfection/Basic.lean)):**
- `lagrangian r G` is the supremum over the probability simplex of $`r!\sum_{e\in G}\prod_{i\in e}x_i`$.
- `lagrangianDensity r t F` is the supremum of `lagrangian r G` over all $`r`$-uniform hosts `G` on some `Fin n` into which `F` does not embed.
- `IsLagrangianPerfect r t F` says that this density equals `lagrangian r (complete r (t - 1))`.

**Proved, with no hypotheses ([PROOF.md](results/yan-peng-sparse-perfection/PROOF.md), [PACKING.md](results/yan-peng-sparse-perfection/PACKING.md)):**
- `YanPengSparsePerfection.yan_peng_sparse_perfection`: for each $`r\ge3`$ there are $`c\gt0`$ and $`t_0`$ such that every $`r`$-uniform `F : Finset (Finset (Fin t))` with $`t\ge t_0`$ and at most $`c\,t^{r/(r-1)}`$ edges is Lagrangian-perfect, and its density equals $`d_{t-1}=(t-1)_r/(t-1)^r`$.
- `yan_peng_conjecture_1_12`: for each $`r\ge3`$ there is $`m_0`$ such that every $`r`$-uniform `F` with $`m\ge m_0`$ edges on $`t\ge(r-1)m+1`$ vertices is Lagrangian-perfect.
- Everything is proved inside the development: the local lemma, the switching coupling for random injections, the compactness of the simplex and the first-order condition at a maximizer. No published result enters as a hypothesis.

**Not formalized:**
- the $`t^{-2}`$ slack in the written link criterion;
- the uniqueness of the extremal weighting;
- PROOF.md §4, the value of $`\Lambda(K_{t-1}-e)`$;
- PROOF.md §5, the optimality of the exponent;
- [EXTENSIONS.md](results/yan-peng-sparse-perfection/EXTENSIONS.md).

The module has nine submodules under `lean/Conjectures/YanPengSparsePerfection/`. All of them are listed in `scripts/verify_lean.sh` before the root, in dependency order.

## Checks

- `lake build Conjectures.YanPengSparsePerfection` succeeds under the default lakefile, and every file compiles with `-DwarningAsError=true`.
- Both audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with 10 new modules.
- The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no blocking issue. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result. #2378 only touches its README row, and `yan-peng-linear-perfection` in #2378 is a different result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
