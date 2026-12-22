## Summary

Completes the Lean proof of [Conjecture 17 of Abreu, Brondani, de Lima and Oliveira](https://github.com/1337isnot1337/solved-conjectures/tree/f4e0126be714ffb50587353c3adc86b55e4867d5/results/abreu-brondani-adjacency-nordhaus-gaddum). The bound $`\lambda_2(G)+\lambda_2(\overline G)\le-1+\sqrt{n^2/2-n+1}`$ was already in Lean, together with equality for the balanced four-class path blow-up. The new module proves that no other graph attains it.

- `equality_iff`: for a simple graph on $`n\ge2`$ vertices, equality holds exactly when $`n=4t`$ for some $`t\ge1`$ and the graph is isomorphic to `pathBlowup t`: four classes of size $`t`$ along a path, with cliques at the ends, independent sets inside and consecutive classes completely joined.
- `sharp_bound`: the inequality and its equality case for graphs on `Fin n`, in the form of the [Prove2Me mission goal](https://github.com/1337isnot1337/solved-conjectures/blob/f4e0126be714ffb50587353c3adc86b55e4867d5/integrations/prove2me/missions/abreu-brondani-adjacency-nordhaus-gaddum/goal.lean). I checked separately that it proves that goal with the mission's own definitions.
- `seidel_spread_sq_eq_iff`: at every order $`n\ge2`$, the Seidel matrices of maximum spread are exactly the two-block matrices whose block sizes differ by at most one, up to switching and negation.

**Difference from the written proof:** the written proof takes the two-block form of an extremal threshold matrix from a classification theorem of Haemers and Topcu. The Lean proof does not use it. Equality forces $`T^2-I`$ to have rank at most two for the threshold matrix $`T`$. With the vertices numbered from $`0`$ in the threshold order, $`T`$ is given by one sign for each later vertex. If these signs first change at position $`a`$ and change again at position $`r`$, then a $`3\times3`$ principal minor of $`T^2-I`$ is $`16(a-1)(r-a)(n-1-r)`$ and has to vanish, so a second change can only be at the last position and two blocks remain (`second_change_last`, `exists_twoBlock`). The equality analysis works with unit vectors orthogonal to the all-ones vector, so it needs no statement about rank-one interlacing.

**Not formalized:** the finite spectral checks in `verify.py`, which are diagnostics. The whole theorem of the written proof is covered. One docstring in the older module, on `even_of_equality`, still says that the full necessity is not formalized. I left it as it is because a change to an existing module makes CI check the whole Lean package. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f4e0126be714ffb50587353c3adc86b55e4867d5/results/abreu-brondani-adjacency-nordhaus-gaddum/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 20 seconds. The imports are narrow, not `import Mathlib`.
- All 12 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (163) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. `check_github_math.py` is left to CI. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `verify.py` and a kernel replay of the new module with its imports from this repository pass.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found no error in the statements or proofs. Its remarks were about wording in the module header and on the scope page, which is corrected. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `AbreuBrondaniAdjacencyNG` has the bound, the threshold matrices, the sharp Seidel spread and equality for the path blow-up. `NormalizedNordhausGaddum` transports a sorted eigenvalue along a relabelling, for the normalized Laplacian | the first is imported and not changed, the second is followed as a pattern |
| Pinned Mathlib | no Seidel matrices, two-graphs, threshold graphs, Courant–Fischer or interlacing theorem. It has sorted eigenvalues, the spectral theorem and reindexing of adjacency matrices | used |
| [TauCeti](https://github.com/TauCetiProject/TauCeti/tree/main/TauCeti/Combinatorics/SimpleGraph/SeidelMatrix) | Seidel matrices with switching, and regular two-graphs. Nothing on spread or threshold graphs in the files that were read | not needed |
| [Prove2Me mission](https://prove2.me/missions/Abreu%E2%80%93Brondani%E2%80%93de_Lima%E2%80%93Oliveira%E2%80%99s_sharp_adjacency_Nordhaus%E2%80%93Gaddum_bound) | open, with no submissions | its goal is restated and proved |
| PaperLib, OpenAI's collection, CSLib Frontier, Lean Pool, GitHub repository search and web search, as far as the pages could be read | no Lean proof of the equality case, or of the spread classification | |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
