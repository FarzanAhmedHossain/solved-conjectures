## Summary

Partial Lean formalization of the [Erdős 301 results](results/erdos-301-density/). The theorem of [proof.md](results/erdos-301-density/proof.md) is proved in full with no assumed theorem.

Let $`f(N)`$ be the largest size of an admissible subset of $`\{1,\dots,N\}`$, for any condition that allows the empty set and passes to subsets and to quotients by a common divisor. Let $`C`$ be the infimum of the finite divisor bounds.
- `limsup_fmax_div_eq_Cinf`: the upper limit of $`f(N)/N`$ is $`C`$. The Lean definition of $`C`$ is the infimum, not the upper limit.
- `summable_exceptional`: for each $`\varepsilon\gt0`$ the sizes with $`|f(N)/N-C|\ge\varepsilon`$ have finite sum of $`1/(N\log N)`$.
- `log_mean_abs_dev_tendsto_zero`: the logarithmic mean of $`|f(N)/N-C|`$ tends to zero.
- `comparison_function` and `sum_abs_sub_Bfun_le`: the comparison function $`B(x)`$ is nonincreasing and tends to $`C`$, and its two-sided series bound has an absolute constant.
- The `erdos301_*` theorems specialize these to sets with no $`1/a=1/b_1+\cdots+1/b_k`$, $`k\ge2`$, in distinct members.

**Differences from the written proof:** the sieve is an elementary grouped Brun sieve proved in the module. One side of the comparison bound uses partial summation in place of a lower-bound sieve.

**Not formalized:** the tree removal, crossing, four-position and transfer theorems, and the bounds $`179/240`$ and $`3/4`$. The ordinary limit remains open. See [FORMALIZATION.md](results/erdos-301-density/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with twelve new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The CONTENTS bullet links the Lean scope. The entry is not in the ranked README table, so no emoji changes. The result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `4ecd83cc04`. The local repository validators pass. `check_github_math.py` is left to CI.
- `docs/lean-status.md` has 555 bytes left under its 200 KiB limit on `main`, and this row takes about 380. This PR fits on current `main`, but only one of my open PRs can merge before that page needs splitting.
- Agents reviewed the formalization adversarially against the written proof. A second review by two agents covered the comparison-function theorems, which were added after the first. They found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, the `research` branch, PR #2580 and every PR head from #2708 through #2724. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
