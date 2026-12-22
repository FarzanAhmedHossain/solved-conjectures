## Summary

Partial Lean formalization of the [Erdős 404 results](results/erdos-404-factorial-sums/). The [fixed-start theorem](results/erdos-404-factorial-sums/fixed-start.md) and the [short-product theorem](results/erdos-404-factorial-sums/hankel.md) behind it are proved with no assumed theorem.

Let $`f(a,p)`$ be the supremum of the $`p`$-adic valuations of finite sums of distinct factorials whose first term is $`a!`$. Lean takes it in the extended natural numbers, so an infinite value would stay infinite.
- `fixed_start`: there is an absolute $`c\gt0`$ with $`f(a,p)\ge\exp(c(\log p)^2/\log\log p)`$ for all large primes $`p`$ and all $`1\le a\le p/2`$. `fixed_start_witness` states it with a finite set.
- `f_one_gt_pow`: $`f(1,p)`$ exceeds every fixed power of $`p`$ for large $`p`$.
- `small_run_length`: the bound on runs of small consecutive products, from integer Hankel determinants.
- `subset_sums_cover`: a long enough run of units with consecutive integer ratios covers every residue by subset sums.

**Not formalized:** the density theorem for varying starts ([integer-levels.md](results/erdos-404-factorial-sums/integer-levels.md), [tail-estimate.md](results/erdos-404-factorial-sums/tail-estimate.md)) and the remark on infinite sequences. Whether $`f(a,p)`$ is infinite for any fixed pair remains open. See [FORMALIZATION.md](results/erdos-404-factorial-sums/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with eleven new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The CONTENTS bullet links the Lean scope. The entry is not in the ranked README table, so no emoji changes. The result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `4ecd83cc04`. The local repository validators pass. `check_github_math.py` is left to CI.
- `docs/lean-status.md` has 555 bytes left under its 200 KiB limit on `main`, and this row takes 310 to 360. This PR fits on current `main`, but only one of my open PRs can merge before that page needs splitting.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, the `research` branch, PR #2580 and every PR head from #2708 through #2727. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
