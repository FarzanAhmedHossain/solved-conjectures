## Summary

Partial Lean formalization of the [Erdős–Szekeres ordered-cluster entry](results/erdos-szekeres-ordered-cluster-profiles/). The [gluing theorem](results/erdos-szekeres-ordered-cluster-profiles/PROOF.md) is fully proved in both directions, for caps, cups and convex position.

**Model.** Points lie in `ℝ × ℝ`, with `orient` the orientation determinant.
- **Caps and cups:** `IsChain σ S` asks every x-ordered triple to have sign σ. `isChain_iff_consecutive` and `orient_neg_iff_slope` match it to the written definition by consecutive slopes.
- **Convex position:** Mathlib’s `ConvexIndependent`.
- **Ordered cluster:** an `OrderedCluster` has distinct x-coordinates, no three collinear points, consecutive blocks, uniform mixed orientations and block representatives.

**Theorems:**
- `maxConv_eq`, `maxCap_eq` and `maxCup_eq` give the exact maximum sizes. Each is the best single block or the best feasible quotient weighted by the block profiles, as in PROOF.md.
- `conv_exact` and `chain_exact` characterize, for each quotient set, which sizes are attained.
- `sum_two_pow_pred_le`, `F_superadditive` and `sum_F_le_two_pow` are the inequality chain and the binomial-window superadditivity.
- `threshold_of_convex_quotient` and `threshold_of_profile_bound` derive the threshold bound. They take the per-block [Baek–Balko](https://doi.org/10.4230/LIPIcs.SoCG.2025.13) Theorem 8 bound, a published external theorem, as the explicit hypothesis `hloc`, and they need at least two blocks. The one-block case is that bound itself.

**Not formalized:** the recursive sharp joint profile, the quota bounds and the arbitrary-slope and weighted-obstruction notes. See [FORMALIZATION.md](results/erdos-szekeres-ordered-cluster-profiles/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, the ordered-cluster section of `docs/lean-status.md`, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`63769c628`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every open PR head through #2699 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
