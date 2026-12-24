## Summary

Proves in Lean the lower bound of [Koiran's real τ-conjecture for two products](https://github.com/1337isnot1337/solved-conjectures/tree/a47f3c9273d64ec4e7fccb33eca04c1cebda2e3d/results/koiran-real-tau). **The conjecture remains open.**

`KoiranRealTau.koiran_real_tau`: for every $`\delta>0`$ there is $`K`$ such that for all $`k\ge K`$ and $`\varepsilon>0`$ there are two products of $`k`$ binomials $`1+x^d`$, with all $`2k`$ exponents distinct and within a factor $`1+\varepsilon`$, equal degree and distinct subset sums, whose difference has at least $`(2/\pi^2-\delta)k\log k`$ distinct positive roots. This is the unrestricted-gap theorem of [LOWER.md](https://github.com/1337isnot1337/solved-conjectures/blob/a47f3c9273d64ec4e7fccb33eca04c1cebda2e3d/results/koiran-real-tau/LOWER.md), with no assumed theorem.

**Not formalized:** the upper bounds ([COMPARABLE.md](https://github.com/1337isnot1337/solved-conjectures/blob/a47f3c9273d64ec4e7fccb33eca04c1cebda2e3d/results/koiran-real-tau/COMPARABLE.md), [PROOF.md](https://github.com/1337isnot1337/solved-conjectures/blob/a47f3c9273d64ec4e7fccb33eca04c1cebda2e3d/results/koiran-real-tau/PROOF.md)) and the stated equivalence of distinct subset sums with coefficients in $`\{0,1\}`$. The status is partial.

## Checks

- `scripts/verify_lean_target.py` on the new root passes: every file in the closure compiles with warnings as errors, every declaration is audited and the kernel replay succeeds.
- The theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list, and `lean_delta.select` picks delta mode. I did not run the full project audit locally; it is left to CI.
- The status row moves from `docs/lean-status-written.md` to `docs/lean-status.md`; CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `881379f2e4`. The local repository validators pass, and the comparison of `check_github_math.py` with GitHub's renderer passes on the changed result pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh.
- An agent reviewed the statement adversarially against the written proof and found no defect. This is not independent human review.

## Search for existing Lean

Coverage of external libraries was incomplete. Upstream `main`, `research` and the open PRs contain no other Lean proof of this bound.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
