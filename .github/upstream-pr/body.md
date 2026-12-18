## Summary

Partial Lean formalization of [Plagne’s asymptotic typical order problem](results/grekos-order-growth/), README rank 10. Its README emoji changes from ⬜ to 🟡.

The written theorem is $`2h-2\le S(h)\le 2h-1`$ for $`h\ge3`$.

**Unconditional:**
- `GrekosOrderGrowth.S_le`: $`S(h)\le 2h-1`$ for every $`h\ge2`$.
- `bad_finite`: if $`(m+1)A`$ is cofinite then only finitely many single deletions $`c`$ leave $`(2m+1)(A\setminus\{c\})`$ non-cofinite.
- `cyclic`: the cyclic group lemma of cover.md with $`v=h-1`$.

**Conditional:** `le_S_of_basis` and `bounds_of_construction` give $`2h-2\le S(h)`$ from one basis with infinitely many bad deletions. That basis is the explicit hypothesis `LowerConstruction h`, not an axiom.

**Not formalized:** the digit and mark construction (blocks.md), the omission construction (construction.md), and the stronger prescribed-deletion-order statement.

**Definitions:**
- `order A` is the least positive $`h`$ with $`hA`$ cofinite in $`\mathbb Z`$, and ⊤ if there is none.
- `typicalOrder A` is the limsup of `order (A \ {a})` along `atTop ⊓ 𝓟 A`.
- `S h` is the sup over bounded-below $`A`$ with `order A ≤ h`.
- The sup replaces the paper's max: an upper bound on the sup bounds the max, and the lower bound is attained by one explicit $`A`$.

This generalizes the $`h=3`$ upper bound in #2592, which is a separate entry (Grekos’s typical order problem). The two modules are independent and share no code.

## Checks

- `lake build Conjectures.GrekosOrderGrowth` succeeds. Both files compile with `-DwarningAsError=true`.
- The axioms are `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module and its submodule are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, landing page, verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
