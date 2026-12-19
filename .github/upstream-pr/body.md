## Summary

Partial Lean formalization of [EFX allocations for additive goods](results/efx-additive-goods/), a partial result on ProofAtlas 390. The repository's own completion argument is formalized, including the Wu–Peng lemmas it uses, which are proved rather than assumed.

**Definitions:** additive valuations `val`; `IsPartialAllocation` (pairwise disjoint bundles, empty bundles allowed); `IsComplete`; `IsEFX`, which removes every good, including goods worth zero; `WeaklyImproves`; and `Obstructs`, the crossing obstruction from the README.

**Proved, with no hypotheses:**
- `exists_complete_efx_weaklyImproving_of_no_obstruction`: for valuations $`v_i=\mu_i((1-t_i)a+t_ib)`$ with $`a,b,\mu\ge0`$ and $`t_i\in[0,1]`$, if no good is obstructed, every partial EFX allocation extends to a complete EFX allocation that weakly improves every agent.
- `exists_weaklyImproving_efx_missing_obstructed`: the strong form. Without the no-obstruction hypothesis, an improving EFX allocation exists in which every missing good is obstructed by subsets of two agents' bundles.
- `twoRays_…` and `lowerBoundary_…`: the README's two corollaries.
- `order_exists_complete_efx_weaklyImproving` and `…_of_least`: the [ordered-preference theorem](results/efx-additive-goods/ORDER.md).
- `layer_…`, `layers_exists_complete_efx_of_base`, `layers_exists_complete_efx` and `threeTypes_dominant_exists_complete_efx`: the [layered results](results/efx-additive-goods/LAYERS.md), including the dominant three-type criterion.

**Not formalized:** the reduction from rank two to the normalized line form; the transfer of the two-ray condition from matrix columns to the endpoint columns $`(a(x),b(x))`$; the full-rank instances in ORDER.md; the floor criterion for three types in LAYERS.md; the examples in "What remains open" and `check.py`.

## Checks

- `lake build Conjectures.EFXAdditiveGoods` succeeds under the default lakefile, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with one new module.
- The status row moved to `docs/lean-status.md` as Partial. The CONTENTS bullet, the landing page, the verification guide and HISTORY are updated. The entry is not in the ranked README table, so no emoji changes.
- The branch is cut from the current upstream `main` (`d1f6b6026`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
