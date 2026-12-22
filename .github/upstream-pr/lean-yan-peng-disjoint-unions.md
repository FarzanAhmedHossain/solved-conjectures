## Summary

Full Lean formalization of [Yan–Peng’s disjoint-union conjecture](results/yan-peng-disjoint-unions/), following [PROOF.md](results/yan-peng-disjoint-unions/PROOF.md). No external theorem is assumed.

An $`r`$-graph is Lagrangian-perfect when its Lagrangian density equals the Lagrangian of the complete $`r`$-graph on one vertex fewer. Fix $`r\ge3`$.
- `disjoint_union_lagrangian_perfect`: there is $`N_0`$ depending only on $`r`$ such that the disjoint union of two perfect $`r`$-graphs of orders $`a,b\ge r`$ with $`a+b\ge N_0`$ is perfect, with density $`(a+b-1)_r/(a+b-1)^r`$. No condition relates the two orders.
- `splitting`: the splitting theorem for optimal weightings.
- `disjoint_union_extremal`: an optimal weighting that attains the bound is uniform on a clique.
- `small_component_lagrangian_perfect`: the corollary of Section 7, with one small component of arbitrary structure.

The written proof’s random rounding in Sections 4 to 6 is replaced by deterministic estimates, and sequences of counterexamples by explicit constants.

**Relation to `YanPengSparsePerfection`:** that module on `main` proves a different theorem by the same authors. The definitions follow it, but patterns here live on an arbitrary finite type, so the needed facts are restated in the new namespace and nothing is imported.

**Not formalized:** numerical thresholds and the finite checks in `check.py`. See [FORMALIZATION.md](results/yan-peng-disjoint-unions/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with fifteen new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Complete. The README emoji changes from ⬜ to ✅, and the CONTENTS row is updated. The result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `4ecd83cc04`. The local repository validators pass. `check_github_math.py` is left to CI.
- `docs/lean-status.md` has 555 bytes left under its 200 KiB limit on `main`, and this row takes 290 to 355. This PR fits on current `main`, but only one of my open PRs can merge before that page needs splitting.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, the `research` branch, PR #2580 and every PR head from #2708 through #2730. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
