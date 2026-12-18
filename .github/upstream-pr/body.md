## Summary

Lean formalization of the [Misère Domination Game](results/misere-domination-game/) path and cycle classification, README rank 232. Its README emoji changes from ⬜ to ✅.

- The game is defined on any finite simple graph. A move picks a vertex whose closed neighbourhood contains an undominated vertex, and the state becomes $`U\setminus N[v]`$. A player with no move wins, which is the misère convention.
- `MisereDominationGame.misere_domination_paths_and_cycles`, on Mathlib's `pathGraph n` and `cycleGraph n` with no local shadowing:
  - on paths ($`n\ge1`$), the second player wins iff $`n=1`$, $`n=5`$ or $`n\equiv2\pmod4`$;
  - on cycles ($`n\ge3`$), the first player wins iff $`n=4`$, $`n=8`$, or $`n\ge13`$ with $`n\equiv1\pmod4`$.
- This holds for every $`n`$, not just a finite range.
- `HA` and `HB` prove the outcome rule for every finite sum of octal 0.337 heaps in a summary-coordinate form, linked to the graph game through `path_state`.
- **Not formalized:** the periodicity disproof (PERIODICITY.md) and the follow-up quotient and cycle-sum pages.

## Checks

- `lake build Conjectures.MisereDominationGame` succeeds. All 9 submodules and the top-level file compile with `-DwarningAsError=true`.
- The axioms are `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Complete. CONTENTS, landing page, AUDIT note, verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
