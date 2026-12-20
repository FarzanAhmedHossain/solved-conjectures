## Summary

Partial Lean formalization of the [Erdős 934 entry](results/erdos-934-line-diameter/). Its [limit theorem](results/erdos-934-line-diameter/LIMIT.md) is proved for both the unmarked and the marked count.

**Definitions** (Mathlib `SimpleGraph`, `lineGraph`, `edist`, `ediam`):
- $`m_t(d)`$ is the supremum of the edge counts of finite graphs of maximum degree at most $`d`$ whose line graph has diameter at most $`t`$.
- $`M_t(d)`$ is the same for marked edge sets with pairwise line-graph distance at most $`t`$.
- Both sets are proved bounded by $`(2d+1)^t`$, so the suprema are attained and no finiteness input is needed.

**Theorems:**
- `m_div_pow_tendsto_sSup` and `M_div_pow_tendsto_sSup`: for $`t\ge2`$, $`m_t(d)/d^t`$ and $`M_t(d)/d^t`$ converge to $`\sup_{b\ge1}m_t(b)/b^t`$ and the corresponding supremum for $`M_t`$.
- `h_div_pow_tendsto_sSup`: the same for $`h_t=m_t+1`$.
- `m_two_div_pow_tendsto_sSup` and `M_two_div_pow_tendsto_sSup`: the case $`t=2`$, with no hypothesis.

The tensor-product construction with walk-parity padding and the liminf/sup argument are proved.

**External hypothesis.** `DegreeDiameterLower (t - 1)` is the order half of [Cames van Batenburg–Korsky, Theorem 1.1](https://arxiv.org/abs/2608.03965): graphs of maximum degree $`\Delta`$ and diameter $`k`$ with at least $`(1-\varepsilon)\Delta^k`$ vertices exist for all large $`\Delta`$. The written proof cites this theorem for the second factor of its product. `degreeDiameterLower_one` proves it for $`k=1`$, so the case $`t=2`$ is unconditional.

**Not formalized:** the strict $`3/2`$ saving bound, the marked-edge saving, and the computer-assisted distance-regular results. See [FORMALIZATION.md](results/erdos-934-line-diameter/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page (which gains a Lean status line), the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`0f68c6610`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every open PR head through #2694 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
