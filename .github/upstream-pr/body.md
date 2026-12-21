## Summary

Lean formalization of the [Erdős–Graham odd-cycle ratio results](results/erdos-554-odd-cycle-ratios/). The main claims of [triangle.md](results/erdos-554-odd-cycle-ratios/triangle.md) and [five.md](results/erdos-554-odd-cycle-ratios/five.md) are proved with no assumed theorem.

- `multicolorRamsey_triangle_lower`: there is $`c\gt0`$ with $`R_k(K_3)\ge(c\sqrt k/(\log k)^3)^k`$ for all large $`k`$.
- `oddCycle_ratio_tendsto_zero`: $`R_k(C_{2\ell+1})/R_k(K_3)\to0`$ for every fixed $`\ell\ge3`$, including the seven-cycle.
- `multicolorRamsey_five_le_prod` and `multicolorRamsey_five_le_factorial`: for every $`k\ge1`$, $`R_k(C_5)\le1+10^6k^4\prod_{j\le k}(\sqrt j+6)\le1+10^6k^4\sqrt{k!}\exp(12\sqrt k)`$.

**Definition.** `multicolorRamsey k H` is the least $`n`$ such that every $`k`$-colouring of the edges of the complete graph on $`n`$ vertices has a monochromatic copy of `H`. `exists_forces` proves the finite Ramsey theorem, so the minimum is attained, and `multicolorRamsey_le_iff` characterizes it.

**The cited upper bound is not assumed.** The written ratio limit cites the [Axenovich–Cames van Batenburg–Janzer–Michel–Rundström bound](https://arxiv.org/abs/2510.17981) with constant $`4\ell-2`$. `multicolorRamsey_oddCycle_le` proves a version with the larger constant $`(\ell+1)(2\ell+10)^\ell`$, following the deletion argument of their Lemma 2.1. That is enough for the limit. The sharper constant is not formalized.

The probabilistic steps are finite counts and averages, and the exponential clocks are replaced by an induction that picks the first element by a weighted average.

The five-cycle ratio is still open and is not claimed. The status is Complete for the stated partial results, as in other partial entries. See [FORMALIZATION.md](results/erdos-554-odd-cycle-ratios/FORMALIZATION.md).

## Checks

- `lake build` of the modules succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with 6 new modules. I did not run the full project audit or the kernel replay locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Complete. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `a4830071c6`. The local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every PR head from #2700 through #2717 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
