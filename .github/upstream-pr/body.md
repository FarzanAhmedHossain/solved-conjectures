## Summary

Complete Lean formalization of [Erdős’s jump conjecture for 4-graphs](results/erdos-1075-uniformity-four/), README rank 10. Its README emoji changes from ⬜ to ✅.

**Proved, with no hypotheses:**
- `Erdos1075UniformityFour.main_theorem`: for every $`\gamma\gt4^{-4}`$ there are $`\varepsilon\gt0`$ and $`N_0`$ such that every $`N\ge N_0`$ admits $`H\subseteq\binom{[N]}4`$ with $`\lvert H\rvert\ge(1+\varepsilon)(N/4)^4`$ in which every nonempty $`S`$ spans fewer than $`\gamma\lvert S\rvert^4`$ edges.
- `not_isJump_three_thirtyseconds`: $`\neg\,\mathrm{IsJump}\,4\,(3/32)`$, where `IsJump` is the Erdős–Frankl–Rödl definition (∃c>0 ∀ε>0 ∀t≥r ∃n₀ …).
- Intermediate results: `ordered_le_one` (the ordered Lagrangian bound), `cycle_bound`, `cycle_gain` and the blow-up counting lemmas.

The proof follows PROOF.md: KKT localization, the square identities, the ordered bound, the cycle cut bound and gain, then the blow-up with padding. The cycle upper bound is proved in the form $`1+8e^4/(n+2)`$ in place of $`1+256/(3n)`$; the proof only needs a bound tending to 1.

**Not formalized:** the classical lower side quoted in the README (every smaller threshold is a jump). It is not part of the new result.

## Checks

- `lake build Conjectures.Erdos1075UniformityFour` succeeds, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Complete. CONTENTS, the landing page, the audit or review file, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
