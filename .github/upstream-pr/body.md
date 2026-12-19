## Summary

Complete Lean formalization of [Zhu’s vertex coloring game questions](results/zhu-coloring-game/), README rank 10. Its README emoji changes from ⬜ to ✅.

**Proved, with no hypotheses beyond the theorem’s own ([reversal.md](results/zhu-coloring-game/reversal.md)):**
- `ZhuColoringGame.zhu_reversal`: for all $`6\le k\lt L`$ there is a finite connected simple graph with chromatic number $`k`$ (Mathlib’s `chromaticNumber`) and game chromatic number $`k`$, such that Bob wins and Alice does not for every palette size $`\ell`$ with $`k\lt\ell\le L`$.
- `gr_reversal`: the same facts for the explicit graph `Gr k (L - 4)` of Section 5.
- `bobWins_iff_not_aliceWins`: determinacy of the modelled game, so the strategy predicates are not vacuous.

The game follows the source: Alice moves first from the empty board, a move colours a blank vertex with a colour unused on its neighbours, Alice wins when every vertex is coloured, and Bob wins as soon as some blank vertex has no available colour. Winning strategies are inductive predicates. The vertex count and the optional endgame searches of `check_reversal.py` are not part of the statement.

## Checks

- `lake build Conjectures.ZhuColoringGame` succeeds, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`, with every submodule before its importers; `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode. The status row moved to `docs/lean-status.md` as Complete. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
