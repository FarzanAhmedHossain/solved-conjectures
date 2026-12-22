## Summary

Partial Lean formalization of the [orientation bounds for Erdős 761](results/erdos-761-orientations/), with no assumed theorem. The Erdős–Neumann-Lara conjecture remains open.

Let $`s=\chi(G)`$, let $`n`$ be the number of vertices, and let $`\delta(G)`$ be the largest number of acyclic classes needed over all orientations of $`G`$.
- `fixed_palette_order_bound`: if $`\delta(G)\le q`$ for fixed $`q\ge2`$, then $`s=O_q(\ln n/L_q(n))`$, where $`L_q`$ is the $`q`$-fold logarithm.
- `maxDichromaticNumber_unbounded_of_log_chromatic`: $`\delta(G)\to\infty`$ when $`n\to\infty`$ and $`s\ge\epsilon\ln n`$.
- `set_defined_orientation_bound`: if adjacency of distinct $`d`$-tuples is a Boolean combination of coordinate equalities and $`s\ge2`$, some orientation needs at least $`c_ds/(\ln(2s))^3`$ colours, even to avoid only monochromatic directed four-cycles. The constant depends only on $`d`$.
- The integral, fractional and bounded-induced-matching cover theorems behind it, with explicit and asymptotic bounds.

**Not formalized:** the quantitative estimate and the disjoint-cycle bound mentioned under the first result, and the construction showing the limits of the method. See [FORMALIZATION.md](results/erdos-761-orientations/FORMALIZATION.md).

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
