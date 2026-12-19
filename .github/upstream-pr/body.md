## Summary

Full Lean formalization of the [simultaneous-congruence result](results/erdos-789-simultaneous-congruences/) on Erdős problem 789. It is a partial result on the problem; the square-root lower bound remains open.

**Proved, with no hypotheses ([PROOF.md](results/erdos-789-simultaneous-congruences/PROOF.md)):**
- `HasCertificate.isAdmissible`: a family of groups, each sharing a residue of additive order greater than its size modulo some $`q_G\ge2`$ that divides every selected integer outside the group, certifies that equal subset sums have equal sizes.
- `upper_bound` and `lower_bound`, combined in `maxFailLen_order`: for lists of nonzero integers of absolute value at most $`k^{2k}`$, the greatest length at which the method can fail to certify $`k`$ positions is $`\Theta(k^2\log k/\log\log k)`$.
- Supporting steps: `korsky_finite`, `threshold_inequality`, `card_comparable_le`, `sum_assigned_le` and `layered_certFails`.

**Analytic input:** none assumed. The prime-sum estimates are derived by partial summation from Mathlib's `Chebyshev.theta_le_log4_mul_x`, `Chebyshev.theta_ge` and `Nat.factorization_lcmUpto`. Mertens' theorems are not used.

**Not formalized:** remarks in the written proof that are outside its main theorems, listed in [FORMALIZATION.md](results/erdos-789-simultaneous-congruences/FORMALIZATION.md#scope), and the finite checker.

## Checks

- `lake build Conjectures.Erdos789SimultaneousCongruences` succeeds under the default lakefile, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with eleven new modules (the root and ten supporting files).
- The status row moved to `docs/lean-status.md` as Complete. The CONTENTS bullet, the landing page, the verification guide and HISTORY are updated. The entry is not in the ranked README table, so no emoji changes.
- The branch is cut from the current upstream `main` (`d1f6b6026`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
