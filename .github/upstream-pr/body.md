## Summary

Complete Lean formalization of [Černý’s conjecture for swaps and directed three-cycles (partial)](results/cerny-two-positions/), a partial-results entry in CONTENTS (no README row). The entry's theorem is fully formalized; Černý's conjecture itself stays open.

**Proved, with no hypotheses, for every $`n`$:**
- `CernyTwoPositions.cerny_swaps_three_cycles`: if $`B\subseteq A`$ consists of single transpositions and single directed 3-cycles whose support graph is connected, and $`A`$ contains a non-bijective letter, then some word over $`A`$ of length at most $`(n-1)^2`$ is a reset word.
- `two_positions`: the two-position theorem of TWO-POSITIONS.md. With an occupied set of size at least 2 and $`r=n-\lvert X\rvert`$ holes, any two distinct positions can both be occupied after at most $`2r`$ letters of $`B`$.
- `path_two_positions_sharp_iff`: on the path the bound $`2r`$ is attained and no shorter word works.

`isShortCycle_iff` ties the letter definitions to Mathlib's `IsSwap` and `IsThreeCycle`.

## Checks

- `lake build Conjectures.CernyTwoPositions` succeeds, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Complete. CONTENTS, the landing page, the audit or review file, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
