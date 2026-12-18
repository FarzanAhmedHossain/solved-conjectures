## Summary

Partial Lean formalization of [Botsford’s interval-difference and cycle-spectrum conjectures](results/botsford-cycle-spectra/), README rank 122. Its README emoji changes from ⬜ to 🟡.

The target is $`d(m)=\Theta(2^{m/2})`$. Here $`d(m)`$ counts the distinct positive difference sets of subsets of an interval of $`m`$ integers.

**Unconditional:**
- `BotsfordCycleSpectra.two_pow_half_le_d`: $`2^{\lfloor m/2\rfloor}\le d(m)`$.
- `two_rpow_isBigO_d`: $`2^{m/2}=O(d(m))`$.
- `dOn_eq_d`: the count does not depend on the interval.
- `d_eq_one_add_sum`: $`d(m)=1+\sum_{1\le n\lt m}g(n)`$.
- `d_isTheta_iff_spanBound`: the theorem is equivalent to $`g(n)=O(2^{n/2})`$.
- `avoid_card_mul`: the matching estimate $`2^{\lvert U\rvert}(3/4)^{\lvert L\rvert}`$.
- `card_parityImg_le`: $`\lvert\mathcal P_n\rvert\le1216\cdot2^{n/2}`$. This is the parity case, Section 3 of ASYMPTOTICS.md.

**Conditional:** `d_isTheta_of_stability_of_intervalCount` derives the full theorem from two hypotheses:
- `StabilityEstimate` (Section 1): containers, arithmetic removal and an inverse argument.
- `IntervalCountBound` (Section 2): the boundary estimate.

Both are stated as `Prop`s and are not axioms. Each is no stronger than the written claim.

**Not formalized:** the upper half without these hypotheses, the exponential convergence of $`d(m)/2^{m/2}`$, the boundary, block and two-hub bounds, and the graph reading as cycle spectra.

**Sanity check:** `#eval` of `d` for $`m=0,\dots,12`$ matches OEIS A067247, which the result's `verify_counts.py` also uses.

## Checks

- `lake build Conjectures.BotsfordCycleSpectra` succeeds. The file compiles with `-DwarningAsError=true`.
- The axioms are `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, REVIEW.md, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
