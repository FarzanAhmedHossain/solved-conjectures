## Summary

Partial Lean formalization of the [disproof of Chae–Lee’s dense sumset conjecture](results/chae-lee-threefold-sumsets/). The conjecture itself is disproved in full, with no assumed theorem.

$`f_k(G)`$ is the largest $`f`$ such that every subset of $`G`$ missing at most $`f`$ points is a $`k`$-fold sumset. The conjecture predicts $`n^{1/k}`$ up to powers of $`\log n`$ whenever multiplication by $`k`$ is injective. The Lean version also allows a threshold on $`n`$, which makes the disproof stronger.
- `chaeLee_conjecture_5_1_false`: the conjecture is false.
- `fk_upper_bound_fails`: the conjectured upper bound fails on binary vector spaces for every odd $`k\ge3`$.
- `fk_lower_exponent_two`: $`f_k(G)\ge n^{2/(k+1)}/(C(\log n)^C)`$ for all large groups of exponent two and odd $`k\ge3`$.
- `construction` and `sampling_num`: the construction and sampling lemmas for general finite abelian groups. Finite weighted counting replaces probability.

**Not formalized:** even $`k`$, cyclic and other bounded-generator groups, elementary abelian groups of odd characteristic, and the upper bound. The written theorem covers those families. The Lean parameters differ from the written ones, as listed in [FORMALIZATION.md](results/chae-lee-threefold-sumsets/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with ten new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡, and the CONTENTS row is updated. The result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `4ecd83cc04`. The local repository validators pass. `check_github_math.py` is left to CI.
- `docs/lean-status.md` has 555 bytes left under its 200 KiB limit on `main`, and this row takes 345 to 375. This PR fits on current `main`, but only one of my open PRs can merge before that page needs splitting.
- An agent reviewed the formalization adversarially against the written proof. Material added or changed afterwards got a second agent review. Neither found a faithfulness defect in the Lean statements. The second found small wording errors in FORMALIZATION.md, now corrected. This is not independent human review.
- Duplicate check: I checked upstream `main`, the `research` branch, PR #2580 and every PR head from #2708 through #2733. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
