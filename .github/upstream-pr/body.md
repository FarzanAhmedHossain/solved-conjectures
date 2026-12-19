## Summary

Partial Lean formalization of [Ge–Lê’s polynomial essential-component problem](results/ge-le-essential-components/), README rank 122. Its README emoji changes from ⬜ to 🟡.

**Proved, with no hypotheses:**
- `GeLeEssentialComponents.exists_set_density_unchanged_by_fg_semigroup_sums`: this is the main theorem of polynomial.md, in Ge and Lê's truncated form.
  - Over any finite field and for every $`0\le\alpha\le1`$, there is one set $`A`$ with $`\lvert A_n\rvert/q^n\to\alpha`$.
  - For every finite `G`, every $`k`$ and every nonempty `H` inside the sums of at most $`k`$ elements of `Submonoid.closure G`, also $`\lvert A_n+H_n\rvert/q^n\to\alpha`$.
- `IsEssentialComponent` is Ge–Lê's definition from page 2. `not_isEssentialComponent_of_fg` and `geLeSet_not_isEssentialComponent` follow.
- `geLe_F2_not_isEssentialComponent` is the negative answer to the final Problem (page 16) in $`\mathbb F_2[t]`$, for exponents in $`\mathbb N`$. `geLe_F2_positive_not_isEssentialComponent` covers positive exponents.

Using a monoid closure and allowing the empty sum only enlarge the allowed `H`, so the statement is at least as strong as the written one.

**Not formalized:**
- The untruncated variant and the power-of-$`n`$ error rate.
- The integer construction (deterministic.md) and the vector-space construction (vector.md).

## Checks

- `lake build Conjectures.GeLeEssentialComponents` succeeds. Every file compiles with `-DwarningAsError=true`.
- The axioms are `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, REVIEW.md, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the Ge–Lê author PDF and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
