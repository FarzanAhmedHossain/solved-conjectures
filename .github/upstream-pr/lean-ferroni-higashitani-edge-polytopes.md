## Summary

Full Lean formalization of the [disproof of Ferroni–Higashitani’s Conjecture 4.9(i)](results/ferroni-higashitani-edge-polytope-ehrhart/), that every edge polytope is Ehrhart positive. No theorem is assumed.

The edge polytope is Mathlib’s real convex hull of the vectors $`e_u+e_v`$, and the count is the number of integer points in the real dilate, which Lean proves finite.
- `ferroni_higashitani_conjecture_4_9_i_false` and `connected_edgePolytopes_not_ehrhart_positive`: the conjecture fails, also for connected graphs.
- `connected_family_not_ehrhart_positive`: the linear coefficient of $`G_{\mathrm{conn}}(4,a)`$ is negative for every $`a\ge15`$. `disjoint_family_not_ehrhart_positive` does the same for $`4K_a`$ and $`a\ge14`$.
- `isEhrhartPolynomial_hubCliques` and `isEhrhartPolynomial_disjointCliques`: explicit Ehrhart polynomials for general clique families.
- `hubCliques_spanning` and `mem_edgeLattice_hubCliques`: the connected examples work under both lattice conventions.
- The growth estimate $`-a^2/16+O(a^{3/2})`$, the four exact fractions, and the two claims about the quadratic coefficient.

**Finite check:** for $`a\lt320`$ a checker proved correct in Lean is evaluated by the kernel with `decide +kernel`. The two runs took about 20 and 45 seconds here. For $`a\ge320`$ the proof uses integral bounds.

**Not formalized:** the polytope dimension, the closed formulas for the individual $`h^*`$ coefficients, the decimal approximations and some remarks. Conjecture 4.9(ii) is a separate open question. See [FORMALIZATION.md](results/ferroni-higashitani-edge-polytope-ehrhart/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with thirteen new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Complete. The README emoji changes from ⬜ to ✅, and the CONTENTS row is updated. The result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `4ecd83cc04`. The local repository validators pass. `check_github_math.py` is left to CI.
- `docs/lean-status.md` has 555 bytes left under its 200 KiB limit on `main`, and this row takes 290 to 355. This PR fits on current `main`, but only one of my open PRs can merge before that page needs splitting.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. The two theorems on affine spanning were added after that review. This is not independent human review.
- Duplicate check: I checked upstream `main`, the `research` branch, PR #2580 and every PR head from #2708 through #2730. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
