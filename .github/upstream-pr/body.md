## Summary

Partial Lean formalization of [Erdős’s seven-summand problem](results/erdos-866-pairwise-sums/).

**Proved ([README](results/erdos-866-pairwise-sums/README.md)), with no hypotheses, for both conventions $`D=\mathbb Z`$ and $`D=\mathbb Z_{>0}`$:**
- `F_add_one_le_T`: $`F_s(\lceil N/2\rceil)+1\le T_{s+2}(N)`$ for every $`s\ge2`$.
- `T_le_F_add`: $`T_{s+2}(N)\le F_s(N)+O_s(1)`$ for $`s\ge4`$.
- `seven_dichotomy`: every $`A\subseteq[1,2N]`$ avoiding seven summands has $`\lvert A\rvert\le N+\max(C\sqrt N\log 2N,\,F_5(\lceil N/2\rceil)+C\log 2N)`$.

**Assuming the published lower bound:** `erdos866_seven_reduction` and `T7_le_F5_add_log_of_lower` give $`F_5(\lceil N/2\rceil)+1\le T_7(N)\le F_5(\lceil N/2\rceil)+O(\log 2N)`$. They take as the explicit hypothesis `hlower` the bound $`T_7(N)\gg N^{2/3}`$ of Koch’s Theorem 3 and the mnn31 construction. It excludes the first case of the dichotomy.

**Not formalized:** the rigidity results of [rigidity.md](results/erdos-866-pairwise-sums/rigidity.md). These are the single residue class modulo four for extremal and near-extremal sets, the bounded number of missing odd numbers, and $`g_7(N)=F_5(\lceil N/2\rceil)+O(1)`$. See [FORMALIZATION.md](results/erdos-866-pairwise-sums/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The top module and its six submodules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, REVIEW.md, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`3854b18a3`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head through #2684. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
