## Summary

Proves in Lean the general bound of [Switching for main eigenvalues](https://github.com/1337isnot1337/solved-conjectures/tree/0991ea9a537645a92bab913d9b5ec320429d8392/results/switching-main-eigenvalues). **The conjecture remains open**: this is the partial theorem, not zero misses.

- `exists_switching`: every finite simple graph has a vertex switching after which every eigenvalue that is not main is a simple integer eigenvalue. With $`s`$ simple integer eigenvalues and $`e`$ edges, at most $`\lfloor s/2\rfloor`$ are missed, and at most $`(24e)^{1/3}/2+1/2`$.
- `all_main_of_simpleIntegers_le_one`: if $`s\le1`$, one switching makes every eigenvalue main.
- `exists_prod_ne_zero`, `exists_sign_hitting`: the rank criterion used for the bound.

The namespace is `Conjectures.SwitchingMainEigenvalues`. The proofs follow [KOSZUL.md](https://github.com/1337isnot1337/solved-conjectures/blob/0991ea9a537645a92bab913d9b5ec320429d8392/results/switching-main-eigenvalues/KOSZUL.md), and no theorem is assumed.

**Not formalized:** the finite reductions and algorithm ([FINITE.md](https://github.com/1337isnot1337/solved-conjectures/blob/0991ea9a537645a92bab913d9b5ec320429d8392/results/switching-main-eigenvalues/FINITE.md)) and the tree theorem ([SQUARES.md](https://github.com/1337isnot1337/solved-conjectures/blob/0991ea9a537645a92bab913d9b5ec320429d8392/results/switching-main-eigenvalues/SQUARES.md)). The status is partial.

## Checks

- `scripts/verify_lean_target.py` on the new root passes: every file in the closure compiles with warnings as errors, every declaration is audited and the kernel replay succeeds.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list, and `lean_delta.select` picks delta mode. I did not run the full project audit locally; it is left to CI.
- The status row moves from `docs/lean-status-written.md` to `docs/lean-status.md`; CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `881379f2e4`. The local repository validators pass, and the comparison of `check_github_math.py` with GitHub's renderer passes on the changed result pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh.
- An agent reviewed the statements adversarially against the written proof, including a check that they are not vacuous, and found no defect. This is not independent human review.

## Search for existing Lean

Coverage of external libraries was incomplete. Upstream `main`, `research` and the open PRs contain no other Lean proof of this bound.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
