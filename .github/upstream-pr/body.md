## Summary

Partial Lean formalization of [Bukh’s algebraically independent distance conjecture](results/bukh-independent-distances/), README rank 10. Its README emoji changes from ⬜ to 🟡.

**Proved, with no hypotheses ([finite.md](results/bukh-independent-distances/finite.md), every step):**
- `BukhIndependentDistances.exists_finite_not_colorable`: for every $`q`$ there are $`k`$ positive distances, algebraically independent over $`\mathbb Q`$, and a finite point set in $`\mathbb R^3`$ whose distance graph is not $`q`$-colourable.
- `bukh_question_false_finite`, `bukh_question_false` and `bukh_question_false_dim`: no constant colours every such distance graph, in $`\mathbb R^3`$ and in every dimension $`n\ge3`$.

The Fourier test, the number-field lattice, the scale lemma, the pairing and cost sums, the sign-vector obstruction, the geometry of the map to $`\mathbb R^3`$ and the choice of independent distances in prescribed intervals are all proved. No external theorem enters as a hypothesis.

**Not formalized:** the planar argument, the transfer theorem and the exact rate $`m^{-k+o(k)}`$, which use the external rigidity and density theorems, and the four- and three-dimensional sign arguments. The headline covers every dimension $`d\ge2`$ and the rate, so the status is partial.

## Checks

- `lake build Conjectures.BukhIndependentDistances` succeeds, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`, with every submodule before its importers; `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
