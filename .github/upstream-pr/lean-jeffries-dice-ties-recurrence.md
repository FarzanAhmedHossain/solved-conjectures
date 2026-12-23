## Summary

Completes the Lean verification of [the dice tournaments entry](https://github.com/1337isnot1337/solved-conjectures/tree/6a56648169d6b013f2035dd715849a17ebb5ea13/results/jeffries-dice-tournaments) by proving its recurrence theorem, with no assumed theorem. The finite construction was already in Lean; the entry was marked 🟡 because the recurrence theorem of [ties.md](https://github.com/1337isnot1337/solved-conjectures/blob/6a56648169d6b013f2035dd715849a17ebb5ea13/results/jeffries-dice-tournaments/ties.md) was not formalized.

`JeffriesDiceTournaments.Ties.jeffries_dice_ties`: let $`p`$ be a finitely supported probability law on the integers. If infinitely many roll counts $`n`$ have equal chances of a positive and a negative sum of $`n`$ independent copies, then $`p`$ is symmetric and every roll count is a tie.

- This is exactly the statement of the Prove2Me mission `jeffries-dice-tournaments`; the mission goal follows from it by unfolding `imbalance`, in a scratch file.
- The proof follows the written argument: an exact trigonometric integral for the imbalance, a Laplace expansion near the origin, an exponentially small remainder, a local ODE argument for the two special phases, and the real-analytic continuation for the other phases. For aperiodic laws and the phases $`0`$ and $`1/2`$ the oddness argument is local and needs no continuation.
- The existing module `JeffriesDiceTournaments.lean` gains one import.

**Not formalized:** the reduction from two dice to their difference law (it stays in [review.md](https://github.com/1337isnot1337/solved-conjectures/blob/6a56648169d6b013f2035dd715849a17ebb5ea13/results/jeffries-dice-tournaments/review.md)). See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/6a56648169d6b013f2035dd715849a17ebb5ea13/results/jeffries-dice-tournaments/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about one minute for the 36 new modules. The imports are narrow, not `import Mathlib`.
- All 3 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The new modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with 36 new Lean files. I did not run the full project audit locally; it is left to CI.
- The README entry keeps its rank (139) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `771568fb60`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. A kernel replay of the whole import closure passes. Every new file also compiles with warnings as errors.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found no defect in the theorem; its four wording notes are fixed. This is not independent human review.

## Search for existing Lean

Made before writing. Coverage of the external libraries was incomplete.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | only the finite construction `JeffriesDiceTournaments` | reused |
| Pinned Mathlib | no local limit theorem for lattice sums with sign counts | written here |
| Web search | the source paper, no Lean proof | nothing copied |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this theorem.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
