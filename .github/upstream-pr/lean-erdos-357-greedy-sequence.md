## Summary

Partial Lean formalization of the [Erdős–Harzheim results](results/erdos-357-distinct-consecutive-sums/) (Erdős 357). Every result in the [greedy note](results/erdos-357-distinct-consecutive-sums/greedy.md) is proved with no assumed theorem.

The sequence starts with $`a_1=1`$ and always takes the least larger integer that keeps all sums of consecutive terms distinct. Lean defines it by recursion and proves that the rule always has a least choice. Write $`B_n`$ for the partial sums.
- `greedy_after_crossing`: $`a_N-a_{s(N)}\le14\cdot2^{20}N^{20/7}`$, where $`s(N)`$ is the last $`t\le N`$ with $`B_{t-1}\le2N^3`$.
- `greedy_log_sum_bound`: $`\sum_{n\le X}a_n/n^4=O(\log\log X)`$.
- `greedy_large_indices_log_density_zero`: for each $`\eta\gt0`$ the indices with $`a_n\ge\eta n^3`$ have logarithmic density zero.
- `greedy_isLittleO_cubic_iff`: $`a_n=o(n^3)`$ exactly when $`a_n-a_{n-1}=o(n^3)`$.
- `large_jump_forces_small_prefix` and `greedy_subsequence_bound`: the condition for a large jump, and $`a_n=O(n^{20/7})`$ along a subsequence.

**Not formalized:** the finite lower bound $`c\sqrt{N\log N}`$, which uses the Delcourt–Postle matching theorem, and the other notes in the package. Whether $`a_n=o(n^3)`$ at every index remains open. See [FORMALIZATION.md](results/erdos-357-distinct-consecutive-sums/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The CONTENTS bullet links the Lean scope. The entry is not in the ranked README table, so no emoji changes. The result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `4ecd83cc04`. The local repository validators pass. `check_github_math.py` is left to CI.
- `docs/lean-status.md` has 555 bytes left under its 200 KiB limit on `main`, and this row takes about 380. This PR fits on current `main`, but only one of my open PRs can merge before that page needs splitting.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, the `research` branch, PR #2580 and every PR head from #2708 through #2724. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
