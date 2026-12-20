## Summary

Complete Lean formalization of [Kempton–Zaitzeff–Muthuprakash’s normalized Nordhaus–Gaddum conjecture](results/normalized-nordhaus-gaddum/).

**Proved ([PROOF.md](results/normalized-nordhaus-gaddum/PROOF.md)), with no hypotheses:** `normalized_nordhaus_gaddum`. There is $`c>0`$ such that every simple graph $`G`$ on a finite vertex type with $`n\ge3`$ vertices satisfies $`\lambda_2(\mathcal L(G))+\lambda_2(\mathcal L(\overline G))\le2-c/\sqrt n`$.

- `normLap G` is $`D^{-1/2}(D-A)D^{-1/2}`$ built from Mathlib’s `lapMatrix`. Isolated vertices get $`0`$ in $`D^{-1/2}`$, as in the source.
- `lambda2 G` is the second-smallest entry of Mathlib’s Hermitian spectrum. `Spectral.lean` proves the Courant–Fischer facts used.
- The proof follows the written argument: test vectors, the row estimate, the sparse case `sparse_false` and the dense case `dense_false`. The compactness steps are replaced by explicit constants for $`n\ge10^{60}`$ (`gap_large`) and a finite minimum for smaller $`n`$ (`gap_pos`).

**Not formalized:** the sharpness of the $`1/\sqrt n`$ rate (the focus graphs), the order-two equality case and any optimal constant. See [FORMALIZATION.md](results/normalized-nordhaus-gaddum/FORMALIZATION.md).

## Checks

- `lake build` of the modules succeeds under the default lakefile, and each file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with eleven new modules (the main module and ten supporting modules under `NormalizedNordhausGaddum/`).
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Complete. The README emoji changes from ⬜ to ✅, and the CONTENTS row, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`d1f6b6026`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
