## Summary

Proves in Lean the case of [Weetman's finiteness conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/29185963dbcbe766081bbe0b26a83981e1023ad3/results/weetman-locally-strongly-regular) that this repository settles, with no assumed theorem. The entry had no Lean work before.

A connected graph is locally strongly regular if the neighbors of every vertex induce a connected noncomplete strongly regular graph with the same parameters $`(v,k,\lambda,\mu)`$.

- `finite_of_mu_eq_one`: such a graph is finite when $`\mu=1`$, for every $`\lambda`$. This includes the case $`\lambda\gt0`$ of the written proof, and also $`\lambda=0`$, which the written proof quotes.
- `finite_of_mu_ge_two_of_lambda_small`: it is finite when $`\mu\ge2`$ and $`\lambda\le\mu`$ or $`\lambda^2\le k`$.
- `finite_of_mu_ge_two_of_eigenvalues`: it is finite when the local eigenvalues $`p\ge0`$ and $`-q`$ satisfy $`q\gt2`$ and $`q^2\le\mu(q-2)`$.
- `isLocallySRG_iff`: the definition does not depend on the choice of instances.

**Why the status is partial:** the entry states the conjecture for all parameters. For the remaining ones with $`\mu\ge2`$ it relies on Theorem 1.15 of Kaizhe Chen's paper. That theorem is not formalized here and is not assumed anywhere.

The draft Prove2Me goal for this entry covers $`\mu=1`$, $`\lambda\gt0`$. I checked separately that `finite_of_mu_eq_one` proves it with the goal's own definitions.

**Proof:** for $`\mu=1`$ the plan of the written proof is followed: a matching along shortest paths, a growth recurrence, a norm bound on square-summable functions and a radial test function. Elementary Hilbert space lemmas replace the spectral theorem. For $`\mu\ge2`$ a positive lower bound on the Bakry–Émery curvature gives finiteness, with curvature estimates that follow Section 6.1 of Chen's paper. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/29185963dbcbe766081bbe0b26a83981e1023ad3/results/weetman-locally-strongly-regular/FORMALIZATION.md).

## Checks

- `lake build` of the new modules succeeds under the default lakefile (`-M4500`) in about two minutes. The imports are narrow, not `import Mathlib`.
- All 4 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with ten new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (69) and changes from ⬜ to 🟡. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `0a4cfe71af`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `check.py` and a kernel replay of the new modules with all their local imports pass.
- An agent reviewed the formalization adversarially against the written proof and read the Lean files. It found four inexact descriptions in comments and on the scope page, which are corrected, and no defect in the code. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Pinned Mathlib | `SimpleGraph.IsSRGWith` and its parameter identity, graph distance, `lp` spaces | imported |
| Mathlib Archive, TauCeti | the friendship theorem and the exclusion of $`\lambda=\mu=1`$ | not needed |
| Shared package | finiteness of balls in a locally finite graph, from Lean Pool | short separate proof, to avoid the percolation imports |
| Other public Lean libraries and web search | no proof of either range | |

The search did not reach every library, and I made no separate search for the curvature criterion.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
