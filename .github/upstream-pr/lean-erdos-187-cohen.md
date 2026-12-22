## Summary

Lean formalization of the main theorem on [Cohen’s logarithmic question](results/erdos-187-cohen/) (Erdős problem 187) and of its negative answer. No external theorem is assumed.

$`L_c(d)`$ is the supremum of the lengths of monochromatic progressions with common difference $`d`$, taken in the extended natural numbers, so an unbounded set of lengths gives infinity.
- `exists_coloring_progression_bound`: one coloring of the integers and constants $`C,D`$ such that every monochromatic progression with common difference $`d\ge D`$ has at most $`C\log d/\log\log d`$ terms.
- `exists_coloring_maxLength_bound` and `exists_coloring_maxLength_little_o`: the same for $`L_c(d)`$, and $`L_c(d)=o(\log d)`$.
- `cohen_logarithmic_guarantee_false`: no $`a\gt0`$ has $`L_c(d)\ge a\log d`$ for infinitely many $`d`$ for every coloring $`c`$.

The proof follows the written construction with different explicit parameters. Finite counting replaces the probability spaces, and compactness gives one coloring of all integers.

**Not formalized:** the paragraph on stability under sparse changes, which gives many terms of each color. No lower bound is proved, and the optimal rate remains open. See [FORMALIZATION.md](results/erdos-187-cohen/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with fourteen new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Complete. The CONTENTS bullet links the Lean scope. The entry is not in the ranked README table, so no emoji changes. The result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `4ecd83cc04`. The local repository validators pass. `check_github_math.py` is left to CI.
- `docs/lean-status.md` has 555 bytes left under its 200 KiB limit on `main`, and this row takes 290 to 355. This PR fits on current `main`, but only one of my open PRs can merge before that page needs splitting.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, the `research` branch, PR #2580 and every PR head from #2708 through #2730. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
