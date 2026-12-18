## Summary

Partial Lean formalization of [Induced cycles with short factors](results/induced-cycles-short-factors/). This entry has no row in the README Results table.

**Proved:**
- `InducedCyclesShortFactors.square_factor_induced_cycles_half`: every finite simple cubic graph with a spanning factor of 4-cycles (chords allowed) has a vertex set $`S`$ with $`G[S]`$ 2-regular and $`|V|\le 2|S|`$. There is no connectivity assumption.
- `joined_tight` and `joined_connected`: for every $`t\ge1`$ the joined examples on $`12t`$ vertices are cubic, connected and square-factored, and attain the bound exactly. This is the sufficiency half of the equality classification.

**Not formalized, as FORMALIZATION.md states:**
- the mixed triangle-and-square theorem;
- its strict inequality;
- the necessity half of the equality classification.

## Checks

- `lake build Conjectures.InducedCyclesShortFactors` succeeds. The file compiles with `-DwarningAsError=true`.
- The axioms are `[propext, Classical.choice, Quot.sound]`; `joined_connected` uses a subset.
- There is no `sorry`, `native_decide` or custom axiom. The finite checks use `decide +kernel`.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, landing page, SQUARES.md note, verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
