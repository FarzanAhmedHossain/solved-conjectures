## Summary

Partial Lean formalization of [Xie–Xu for two successive matroid quotients](results/xie-xu-matroid-quotients/).

**Proved ([proof.md](results/xie-xu-matroid-quotients/proof.md)):**
- `xie_xu_quotient_chain` and `xie_xu_quotient_chain_binomial`: for Mathlib matroid quotients $`M\to H\to N_i`$ dropping at most one rank at each step, with positive weights, the weighted totals satisfy $`k(n+1-k)I_k^2\ge(k+1)(n+2-k)I_{k-1}I_{k+1}`$.
- `xie_xu_quotient_chain_conj17` and its binomial form: the normalization of Xie–Xu Conjecture 17 for this class.
- `xie_xu_grouped_pair` and its binomial form: the special case of an ordinary matroid with two independent elements grouped into one item.
- `feasible_isAdditive2Matroid`, with no hypothesis: the marker system is an additive 2-matroid.
- `atMostOnePositive_of_eig`, with no hypothesis: the step from the Hessian eigenvalue condition to the reverse Cauchy–Schwarz form, by the spectral theorem.

**Hypotheses:** `IndepPolyLorentzian` (Brändén–Huh and Anari–Liu–Oveis Gharan–Vinzant, with closure under nonnegative substitution) and `ComplPolyLorentzian` (the complement form cited in the proof). Both are published facts about Lorentzian polynomials that are not in Mathlib.

**Not formalized:** the version with an extra ordinary matroid constraint $`K`$, the covering of every quotient of rank drop at most two by one-marker chains, the criterion for the whole conjecture and the audit examples. See [FORMALIZATION.md](results/xie-xu-matroid-quotients/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`d1f6b6026`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
