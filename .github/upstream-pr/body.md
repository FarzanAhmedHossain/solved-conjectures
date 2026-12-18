## Summary

Partial Lean formalization of [Bienvenu–Girard–Lê’s typical order problem for translatable semigroups](results/grekos-group-orders/), README rank 122. Its README emoji changes from ⬜ to 🟡.

The written theorem says $`S_G(h)=2h-1`$ for every infinite abelian group $`G`$ and $`h\ge2`$. For translatable semigroups it says $`2h-2\le S_T(h)\le 2h-1`$.

**Proved, with no hypotheses beyond the group setting:**
- `GrekosGroupOrders.S_le`: $`S_G(h)\le 2h-1`$ in every infinite abelian group, for $`h\ge2`$.
- `S_eq_of_dilFull`: $`S_G(h)=2h-1`$ whenever every dilate $`d\cdot G`$ with $`1\le d\le 2h-1`$ has the cardinality of $`G`$. This holds for groups of every cardinality: the symmetric construction is formalized as a transfinite iteration along a minimal well-order, including singular cardinals.
- `S_eq_of_exponent_two`: $`S_G(h)=2h-1`$ when $`g+g=0`$ for all $`g`$.
- `S_eq_of_torsionFree`, `S_eq_of_divisible` and `S_int` are corollaries.
- `main` combines the above.

**Not formalized:**
- Groups with a small dilate and exponent other than two, such as infinite direct sums of $`\mathbb Z/3`$. These need the prime-field construction (sharp.md) and the quotient lifting (uniform.md).
- The semigroup bounds, the finite-deletion, bounded-exponent and face results, and the stronger statement about deleting any set of size less than $`\lvert G\rvert`$.

**Definitions:**
- `order A` is the least positive $`h`$ with `h • A` cofinite, and ⊤ if there is none.
- `typicalOrder A` is the least $`k`$ with `order (A \ {a}) ≤ k` for all but finitely many $`a\in A`$.
- `S G h` is the sup of `typicalOrder A` over all `A : Set G` with `order A ≤ h`.

This module is independent of #2600 (Plagne’s problem over the integers) and shares no code with it.

## Checks

- `lake build Conjectures.GrekosGroupOrders` succeeds. The file compiles with `-DwarningAsError=true`.
- The axioms are `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, REVIEW.md, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
