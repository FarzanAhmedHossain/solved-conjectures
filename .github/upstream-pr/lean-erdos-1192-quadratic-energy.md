## Summary

Partial Lean formalization of the [Erdős 1192 results](results/erdos-1192-quadratic-energy/). The graph theorem of [PROOF.md](results/erdos-1192-quadratic-energy/PROOF.md) is proved with no assumed theorem. The theorem on [signed translates](results/erdos-1192-quadratic-energy/SIGNED.md) is not formalized.

Let $`r\ge3`$, let $`p\gt r`$ be prime, and put $`k=\min(d,r-1)`$ and $`\delta=k(r-1)-k(k+1)/2`$. `energy r B` counts the ordered pairs of $`r`$-tuples from $`B`$ with equal sums. All constants are uniform in $`p`$.
- `energy_lower_bound`: if $`B`$ contains at least $`cp^d`$ points $`Q(x)+e`$, with $`Q`$ of degree at most two, $`e\in T`$ and $`\lvert rT\rvert\le p^h`$, then $`E_r(B)\ge Cp^{rd}(1+p^{\delta-h})`$. `energy_lower_bound_union` extends this to boundedly many colours.
- `graph_threshold_sharp`: for every $`h\le(r-1)d`$ some graph with $`h`$ coordinates of degree at most $`r`$, and the others at most quadratic, matches this bound up to a constant.
- `graph_threshold_sharp_cubic`: cubics suffice when $`d\ge2r-4`$.
- `energy_threshold_iff` and `energy_threshold_iff_cubic`: such graphs can have energy $`O(p^{rd})`$ uniformly in $`p`$ exactly when $`h\ge\delta`$.
- `digit_energy_lower_bound_int` and `digit_energy_lower_bound_zmod`: the digit-encoding remark of Section 5.

**Differences from the written proof:** the count of rearrangements uses the constant $`r^r`$ in place of $`r!`$, and the cubic count recovers the second frame with dual functionals instead of common eigenlines.

Erdős’s problem is still open for orders at least three. See [FORMALIZATION.md](results/erdos-1192-quadratic-energy/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with ten new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The CONTENTS bullet links the Lean scope. The entry is not in the ranked README table, so no emoji changes. The result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `4ecd83cc04`. The local repository validators pass. `check_github_math.py` is left to CI.
- `docs/lean-status.md` is now about 200 bytes below its 200 KiB limit, so the status row is short and the details are in FORMALIZATION.md. This PR fits on current `main`, but the page will go over the limit once a few more rows land and will then need splitting.
- Agents reviewed the formalization adversarially against the written proof. A second review covered the threshold, union and digit-encoding theorems, which were added after the first. They found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every PR head from #2711 through #2721 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
