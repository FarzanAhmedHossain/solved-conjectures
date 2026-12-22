## Summary

Completes the Lean formalization of the [density theorem for augmented graphs](results/turan-augmented-pentagon/), which answers Open Problem 6.1 of Pikhurko, Yang and Zhu ([arXiv:2610.11757v2, p. 23](https://arxiv.org/pdf/2610.11757v2#page=23)). The construction behind the lower bound was already in Lean. The new module proves both density bounds, with no assumed theorem.

For a finite graph $`F`$, the $`r`$-uniform hypergraph $`F^{(r)}`$ is obtained by adding the same $`r-2`$ new vertices to every edge of $`F`$.

- `augmented_density_bounds`: if $`F`$ has chromatic number three and $`r\ge2`$, then the Turán density $`\pi(F^{(r)})`$ exists as a limit and $`1/(728r)\le\pi(F^{(r)})\le1/r`$.
- `augmented_density_lower` needs only that $`F`$ is not 2-colorable, and `augmented_density_upper` only that $`F`$ is 3-colorable.
- `augmented_pentagon_density_bounds` and `augmented_pentagon_density_isTheta`: for the five-cycle the density has order $`1/r`$, the order asked for in the source.
- `exists_box`: for all $`m`$, $`d`$ and $`\delta\gt0`$ and all large $`n`$, every set of at least $`\delta n^d`$ points of $`[n]^d`$ contains a product of $`d`$ sets of size $`m`$. The upper bound uses it for $`d=3`$.
- `contains_augmentation_iff`: containing the hypergraph $`F^{(r)}`$ is the same as the containment used in the earlier module.

**Differences from the written proof:**

- In the induction step for `exists_box`, tuples of last coordinates are counted with the power mean inequality instead of choosing a random subset of them.
- The error terms $`o(n^{r+1})`$ are replaced by an explicit $`\delta`$, and $`n\to\infty`$ is taken for fixed $`\delta`$.

**Not formalized:** the finite checks in `verify_checksum.py`, which are diagnostics, and the comparison with earlier results. The leading constant is open in the written proof as well. See [FORMALIZATION.md](results/turan-augmented-pentagon/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 10 seconds. The imports are narrow, not `import Mathlib`.
- All 8 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (83) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. `check_github_math.py` is left to CI. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `results/turan-augmented-pentagon/verify_checksum.py` passes.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. Its only finding was an imprecise sentence on the scope page, which is corrected here. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `TuranAugmentedPentagon` has the construction. `TuranGrowingFacets` has the Turán density of any forbidden hypergraph and the existence of the limit. No lemma on boxes in dense sets | both imported |
| Pinned Mathlib | power means, Cauchy–Schwarz, double counting, chromatic numbers of cycles. `SimpleGraph.turanDensity` and the Erdős–Stone theorem are for graphs only | used, except the last two |
| [PaperLib `HypergraphTuran.lean`](https://github.com/google-deepmind/formal-papers/blob/7f25530861ff70bbdf0eaaf1e2710275dd63c378/PaperLib/Combinatorics/ExtremalGraphTheory/HypergraphTuran.lean) | Erdős's theorem on complete $`r`$-partite $`r`$-graphs, which includes the box lemma, for a newer toolchain | not ported; the direct induction here is short and covers every number of coordinates |
| [PaperLib `CodegreeSquared.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Hypergraph/CodegreeSquared.lean) | the pair count, for 3-graphs only | proved here for every $`r`$ |
| [TauCeti](https://github.com/TauCetiProject/TauCeti), [CSLib Frontier](https://github.com/cslib-community/cslib-frontier) and [OpenAI's collection](https://github.com/openai/math), by file or theorem name as far as the lists could be read | nothing on Turán densities of hypergraphs | |
| Formalized papers by arXiv number, GitHub repository search and web searches | no Lean proof for augmentations | |
| `integrations/prove2me` and `integrations/mission-proofs` | no mission for this result | |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
