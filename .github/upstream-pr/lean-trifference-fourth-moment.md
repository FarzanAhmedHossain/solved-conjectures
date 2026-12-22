## Summary

Full Lean formalization of the [weighted fourth-moment estimate for trifferent codes](results/trifference/), as proved in [MOMENT.md](results/trifference/MOMENT.md), with no assumed theorem. It is a partial result on the trifference problem: no new rate bound follows, and the growth rate remains open.

A ternary code is trifferent if every three distinct words have a coordinate with three different letters. For a trifferent code of $`M`$ words of length $`n`$:
- `weighted_fourth_moment`: the fourth moment of its Fourier sums, with arbitrary complex coefficients and weight $`t`$ in $`[1/3,1]`$, is at most $`9(2+2t)^n`$ times the squared $`\ell^2`$ norm of the coefficients, squared.
- `signed_triple_bound`: the signed triple sum is at most $`5M(9/2)^{n/4}`$.
- `offDiagonal_bound` and `tilted_offDiagonal_bound`: the bounds on the off-diagonal part of the polynomial, uniform in the code size.
- `card_incident_le` and `incidence_base_two_optimal`: the count of coincident pair sums, and the example showing that its exponential base cannot be lowered.

The signed sum and the polynomial are transcribed from the written note. They were not compared with the paper of Girardi, Della Fiore, Lami and Dalai. See [FORMALIZATION.md](results/trifference/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Complete. The CONTENTS bullet links the Lean scope. The entry is not in the ranked README table, so no emoji changes. The short trifference section of `docs/lean-status.md` now links the Lean proof. The result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `4ecd83cc04`. The local repository validators pass. `check_github_math.py` is left to CI.
- `docs/lean-status.md` has 555 bytes left under its 200 KiB limit on `main`, and this row takes 310 to 360. This PR fits on current `main`, but only one of my open PRs can merge before that page needs splitting.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. After that review one hypothesis of `signed_triple_bound` and its variants was weakened to match the note. This is not independent human review.
- Duplicate check: I checked upstream `main`, the `research` branch, PR #2580 and every PR head from #2708 through #2727. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
