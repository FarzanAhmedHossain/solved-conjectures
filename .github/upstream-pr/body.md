## Summary

Complete Lean formalization of [Brown–Cameron’s independence-root sector and stability problems](results/brown-cameron-stability/).

**Proved ([proof](results/brown-cameron-stability/PROOF.md)), with no hypotheses:**
- `brown_cameron_stability`: for every $`0<p<1`$, $`\limsup_n\Pr(\text{the independence polynomial of }G(n,p)\text{ has a root with positive real part})\ge1-e^{-(1-p)^2}`$ and $`\limsup_n\Pr(\text{its coefficients are not log-concave})\ge1-e^{-(1-p)}`$. `limsup_prob_hasRootRePos_ge` and `limsup_prob_notLogConcave_ge` state the two halves separately.
- `coeff_ineq_of_closedLeftRoots`: the root obstruction $`a_{k-1}a_{k-2}\ge a_ka_{k-3}`$ for a real polynomial of degree $`k`$ with positive leading coefficient and all roots in the closed left half-plane. `exists_root_re_pos_of_coeff_lt` gives its contrapositive.

$`G(n,p)`$ is the finite product probability on edge sets, linked to `SimpleGraph (Fin n)`. The second-moment concentration, threshold tuning and the avoidance estimate for $`\Pr(X_k=0)`$ are all proved in the module, so no Janson or Poisson theorem is assumed.

**Not formalized:** nothing in the stated theorem. The exact computations in `verify.py` remain a separate check. See [FORMALIZATION.md](results/brown-cameron-stability/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The top module and its six submodules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Complete. The README emoji changes from ⬜ to ✅. The CONTENTS row, the landing page, REVIEW.md, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`3854b18a3`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head through #2684. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
