## Summary

Partial Lean formalization of the [GDN primitivity entry](results/gdn-primitivity/). Theorems 1 and 2 of the [walk note](results/gdn-primitivity/walks.md) are fully proved.

**Setting (`Hyp A`):** $`A`$ is an entrywise nonnegative real matrix of order $`n\ge2`$, strongly connected, whose characteristic polynomial splits with nonnegative roots. `Hyp.of_complex` derives this from the complex-eigenvalue form. Diagonalizability is not assumed, matching the note’s remark.

- `theorem1_general`: if the support has a walk $`W`$ of length $`d`$ visiting $`s`$ vertices, then $`(A^m)_{W_0W_d}\gt0`$ for every $`m\ge d+2(n-s)`$. `theorem1_cycle`, `theorem1_loop` and `theorem1_short_cycle` prove the cycle refinements and bound (2).
- `theorem2_entry` and `theorem2_index`: for the class defined by the marking procedure, $`(A^m)_{uv}\gt0`$ for all $`m\ge\lfloor(3(n-1)-\mathrm{dist}(u,v))/2\rfloor`$. Hence the index is at most $`\lfloor3(n-1)/2\rfloor`$. `theorem2_index_of_covers` and `theorem2_index_of_minors` prove the corollary for nested cycle covers and nonzero leading minors.

The spectral bound (5) is proved, not assumed. The module proves Jacobi's formula in power-series form and derives the Newton-type recurrence for $`\det(I-xA_{S^c})/\det(I-xA)`$ from it. That gives nonnegative coefficients and walk lengths. A discrete Rolle argument bounds the sign alternations.

**Not formalized:** the arbitrary-order bound of `general.md`, the computer-assisted maxima for $`n=10,\dots,15`$, and the boundary and variation notes. See [FORMALIZATION.md](results/gdn-primitivity/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page (which gains a Lean status line), REVIEW.md, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`0f68c6610`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every open PR head through #2692 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
