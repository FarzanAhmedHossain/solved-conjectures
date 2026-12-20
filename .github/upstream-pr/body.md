## Summary

Partial Lean formalization of [Mobile general position complexity](results/mobile-general-position-complexity/).

**Proved ([PROOF.md](results/mobile-general-position-complexity/PROOF.md)), with no hypotheses:**
- `mobAtLeast_iff_reconf`: the proper four-colouring reachability instance is a yes-instance if and only if the host graph meets the mobile general position threshold.
- `startSet_mobile_iff_reconf`: the same with a supplied initial set.
- `compMobAtLeast_iff_reconf` and `startSet_completelyMobile_iff`: the same for complete mobility, including a supplied set under any labelling.
- `host_structure`: the host graph is connected, has diameter two and has more than half of its vertices universal.
- `mobile_iff_mobileSeq`: the schedule formulation used in the proof matches the move relation.

General position, shared geodesics and robot moves are defined as in the source. A geodesic is a walk whose length equals the distance.

**Not formalized:** PSPACE membership and hardness and the polynomial size of the reduction (Mathlib has no complexity classes), the cited Bonsma–Cereceda theorem, the transfer of long recolouring sequences to long schedules, and the separate cone result in CONE.md. See [FORMALIZATION.md](results/mobile-general-position-complexity/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡, and the CONTENTS row, the landing page, AUDIT.md, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`3794f408c`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
