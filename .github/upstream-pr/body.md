## Summary

Partial Lean formalization of [Erdős’s square-modulus density question](results/erdos-676-square-density/), README rank 122. Its README emoji changes from ⬜ to 🟡.

**Proved, with no hypotheses (Theorem 1 of proof.md):**
- `Erdos676SquareDensity.erdos676_density_criterion`: for $`0\le w_m\le m^2`$ and $`a_0\ge1`$ the exceptional set has a natural density (defined explicitly by limits of counting ratios), and it is positive if and only if every $`w_m\lt m^2`$ and $`\sum w_m/m^2\lt\infty`$.
- `erdos676_almost_all_k_hits` and `erdos676_density_one_k_hits`: when the sum diverges, almost every $`n`$ has at least $`k`$ hitting bases, for each fixed $`k`$.
- `erdos676_reciprocal_criterion` and `erdos676_printed_criterion_all_widths`: the reciprocal form and the form printed in the problem, for arbitrary widths.

**Not formalized:** the uniform concentration estimate (Theorem 2) and Corollaries 3 and 4. The module's `second_moment` is a weaker variance bound with constants depending on the truncation; FORMALIZATION.md says so.

## Checks

- `lake build Conjectures.Erdos676SquareDensity` succeeds, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`, every submodule before its importers; `replay_plan` accepts the replay list. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the audit or review file, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
