## Summary

Partial Lean formalization of [Green–Ruzsa’s prime sumset prediction](results/green-ruzsa-prime-sumsets/), README rank 66. Its README emoji changes from ⬜ to 🟡. The main theorem is formalized in full; only the companion difference-set theorem is not.

**Proved, with no hypotheses ([PROOF.md](results/green-ruzsa-prime-sumsets/PROOF.md)):** `SS p` is the finset of all `A + A` for `A : Finset (ZMod p)`, with Mathlib’s pointwise addition.
- `GreenRuzsaPrimeSumsets.green_ruzsa_sumset_lower_bound`: there are $`c\gt0`$ and $`N_0`$ such that every prime $`p\ge N_0`$ satisfies $`c\,p^{2+\alpha}(\log p)^{-2}2^{p/3}\le\#\mathrm{SS}(p)`$, where $`\alpha=\tfrac7{12}\log_2(3/2)`$. The proof takes $`c=(\log2)^2/267264`$; $`N_0`$ is not computed numerically.
- `green_ruzsa_prediction_false`: there are no $`C,N`$ with $`\#\mathrm{SS}(p)\le Cp^22^{p/3}`$ for all primes $`p\ge N`$.
- `SS_bound_finite`: the explicit finite inequality behind both, for each prime with $`\ell=\lfloor\log_2(p/3)\rfloor`$ large enough.
- The proof follows the written argument: the word-recording construction and identity (1), the union bounds (3) and (4) as exact counts over `Fin m → Bool`, the overlap bound (7) and the count of affine images. No theorem on the distribution of primes is used.

**Not formalized:** the [difference companion](results/green-ruzsa-prime-sumsets/DIFFERENCES.md), which needs container and removal theorems that Mathlib lacks.

## Checks

- `lake build Conjectures.GreenRuzsaPrimeSumsets` succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`; `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, REVIEW.md, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
