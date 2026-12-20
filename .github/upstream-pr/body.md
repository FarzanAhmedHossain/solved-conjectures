## Summary

Partial Lean formalization of [Erdős–Sárközy squarefree sumsets](results/erdos-1109-squarefree-sumsets/).

**Proved ([slicing.md](results/erdos-1109-squarefree-sumsets/slicing.md)):**
- `energy_bound`, with no hypotheses: there are $`c>0`$ and $`N_0`$ such that if $`N\ge N_0`$ and $`A\subseteq[1,N]`$ has every pair sum squarefree, including $`a+a`$, then $`E(A)\le\lvert A\rvert^{3-c/\log\log N}`$. Explicit witnesses are $`c=1/320000`$ and $`N_0=\lceil e^{2^{24}}\rceil`$. `additiveEnergy_eq_addEnergy` identifies the energy with Mathlib’s `addEnergy`.
- `size_bound_of_supEstimate_of_yuLemma4`: $`\lvert A\rvert\le N^{11/15-c'/\log\log N}`$ for large $`N`$, from the two hypotheses below.

**Hypotheses (size bound only):** `SupEstimate`, a large-sieve-type bound for trigonometric polynomials sampled at well-spaced points, and `YuLemma4`, Yi Yu’s four-fraction count. Both are published estimates that are not in Mathlib.

**Not formalized:** proofs of the two hypotheses. See [FORMALIZATION.md](results/erdos-1109-squarefree-sumsets/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, slicing-audit.md, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`3794f408c`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
