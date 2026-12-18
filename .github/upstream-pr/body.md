## Summary

Partial Lean formalization of [Klotz’s logarithmic density question](results/klotz-linear-equation/), README rank 66. Its README emoji changes from ⬜ to 🟡.

**For every equation** $`\sum_i c_in_i=0`$ with $`k\ge1`$ integer coefficients:
- `tendsto_L_div_log`: $`L(N)/\log N`$ converges. $`L(N)`$ is the largest harmonic sum up to $`N`$ over free sets, where variables may repeat.
- `klotz_limit_exists_and_sup_le_limit`: in addition, $`\sup_A\liminf H_A(N)/\log N\le\sup_A\limsup H_A(N)/\log N\le\lim L(N)/\log N`$.
- `klotzStatement_iff` reduces the boxed equality to the remaining reverse inequality.

**Full equality** (`klotzStatement_of_*`) is proved for equations:
- with zero coefficient sum;
- with all coefficients of one sign;
- with at most two nonzero coefficients.

**Not formalized:** the main case, at least three nonzero coefficients with mixed signs and nonzero sum. This is proof.md Sections 2–5 and the scale-limit lemma.

The module reuses `Conjectures.PomeranceSarkozyMertensRemainder`, which is already on `main`.

## Checks

- `lake build Conjectures.KlotzLinearEquation` succeeds under the default lakefile options, with no warnings under `-DwarningAsError=true`.
- The axioms are `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, landing page, verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
