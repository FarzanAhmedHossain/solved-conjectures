## Summary

Proves [Arista and Rivero's uniqueness conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/7ab0434e2e7479888a55b68192e97f0da73327d4/results/arista-rivero-uniqueness) in Lean, with no assumed theorem. The entry had no Lean work before.

Let $`X`$ be a real Lévy process with an independent exponential lifetime $`\zeta`$ of rate $`q\ge0`$, infinite for $`q=0`$. Let $`U`$ be its potential measure and $`I=\int_0^\zeta e^{X_s}\,ds`$.

- `densityEquation_unique`: two probability densities on the positive half-line that solve the density equation agree almost everywhere. This is the conjecture. `densityEquation_unique_unkilled` is the case without killing. No drift condition is needed.
- `renewalEquation_iff`, `exists_solution_iff`, `existsUnique_solution`: a probability measure solves the renewal equation exactly when $`I`$ is almost surely finite and has this law. For uniqueness the exponential test functions suffice (`law_eq_of_renewalEquation`).
- `densityEquation_iff_renewalEquation`: the two forms of the equation are equivalent for densities.
- `stability_formula`, `stability`, `stability_density`: an error of at most $`\varepsilon`$ in the equation gives an error of at most $`2\varepsilon`$ in the Laplace transform.

The definition of a Lévy process asks for measurable variables, independent and stationary increments and almost surely càdlàg paths. Joint measurability and the Markov property at a fixed time are proved.

The draft Prove2Me goal for this entry describes the process by its finite-dimensional laws and killing by an exponential weight. I checked separately that `densityEquation_unique` proves it with the definitions of the goal. The drift hypothesis of the goal is not needed.

**Not formalized:** the existence of a density of $`I`$, the examples in the audit, and the known equivalence of finiteness of $`I`$ with drift to minus infinity. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/7ab0434e2e7479888a55b68192e97f0da73327d4/results/arista-rivero-uniqueness/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 15 seconds. The imports are narrow, not `import Mathlib`.
- All 13 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (142) and changes from ⬜ to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `0a4cfe71af`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. A kernel replay of the new module passes.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found one inexact docstring and two outdated sentences on the result pages, which are corrected, and no defect in the code. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Pinned Mathlib | independent increments, càdlàg paths, exponential law, complex moment-generating function | imported |
| TauCeti | Lévy processes, increments after a fixed time, uniqueness of Laplace transforms | nothing copied. The Laplace proof here follows the outline of theirs, with credit |
| Shared package, other public Lean libraries, web search | no renewal equation or exponential functional of a Lévy process | |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this theorem.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
