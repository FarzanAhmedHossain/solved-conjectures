## Summary

Lean formalization of the coverage theorem in [Guy’s Sylver Coinage Question 11](results/sylver-coinage-grundy-four/).

**Proved ([coverage.md](results/sylver-coinage-grundy-four/coverage.md)), with no hypotheses:**
- `every_nat_is_grundy_of_option_of_four`: every natural number is the Grundy value of some position one move after 4.
- `every_nat_is_option_value_of_four`: the same statement in terms of option values.
- `omega_add_one_le_grundy_four`: $`G(\{4\})\ge\omega+1`$.

The module defines the game itself. A position is a finite set of played numbers. A move names a number outside the submonoid they generate, with the source’s convention for 1. It proves that the move relation is well founded, defines ordinal Grundy values by mex, and follows the written argument: absorption mod 4, least residue representatives, the counting inequality and the two coincidence arguments. `hit_bound` proves the counting inequality with right side $`r+1`$, which is slightly stronger than the written $`r+2`$.

**Not formalized:** the finite-state certificates for the first twelve even replies and the open upper bound. They are separate from the theorem. See [FORMALIZATION.md](results/sylver-coinage-grundy-four/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Complete. The landing page’s theorem is fully formalized, and the certificates are flagged as separate. The entry is not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, audit.md, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`3794f408c`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
