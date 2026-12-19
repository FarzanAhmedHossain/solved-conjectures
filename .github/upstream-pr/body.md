## Summary

Partial Lean formalization of [Erdős’s reciprocal growth question for consecutive sums](results/erdos-consecutive-reciprocal-growth/), README rank 167. Its README emoji changes from ⬜ to 🟡. The construction and both growth bounds are formalized. The one analytic input, display (1) of the written proof (from Ford’s Corollary 2), enters in a weakened form as the explicit hypothesis `FordHypothesis`.

**Hypothesis:** `FordHypothesis` says that some $`\delta\gt0`$, $`C`$ and $`y_0`$ satisfy the following. For natural $`y\ge y_0`$ and $`Z\ge y^2`$, at most $`CZ/(\log y)^\delta`$ integers $`m\in[1,Z]`$ have a divisor in $`(y,8y]`$. Ford’s theorem gives a specific $`\delta`$; any power-of-log saving suffices here.

**Proved ([reciprocal-growth.md](results/erdos-consecutive-reciprocal-growth/reciprocal-growth.md)):**
- `erdos_consecutive_reciprocal_growth`: from `FordHypothesis`, there is a strictly increasing positive sequence $`a`$ with $`a_m\ne a_s+\dots+a_{e-1}`$ for all indices with $`e\ge s+2`$, and constants $`c_1,c_2\gt0`$, $`x_0`$ with $`c_1(\log\log x)^2\le\sum_{a\in A,\,a\lt x}1/a\le c_2(\log\log x)^2`$ for every real $`x\ge x_0`$.
- `erdos_consecutive_reciprocal_growth_unbounded`: the ratio of the reciprocal sum to $`\log\log x`$ tends to infinity.

**Differences from the written proof** (listed in [FORMALIZATION.md](results/erdos-consecutive-reciprocal-growth/FORMALIZATION.md)): the stage parameters are cruder ($`X=2^{5^t}`$, $`D=2^{4^t}`$), which changes only constants.

**Not formalized:** Ford’s estimate itself; the finite checker; the open optimal-order question and Erdős problem 839.

## Checks

- `lake build Conjectures.ErdosConsecutiveReciprocalGrowth` succeeds under the default lakefile, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with one new module.
- The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`d1f6b6026`, after #2636). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
