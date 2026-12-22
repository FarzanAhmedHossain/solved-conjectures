## Summary

Completes the Lean proof of the negative answer to [Question 1.17 of Blanco, Criado and Santos](https://github.com/1337isnot1337/solved-conjectures/tree/1b2ac3b81220af17a3e370984c2dbaa9916f8a0f/results/cosimple-zonotope-containment). The 36-dimensional example with 38 generators was already in Lean. The new module proves the general part of the written theorem.

- `cosimple_zonotope_family`: for every $`k\ge2`$ and every $`D`$ there are a dimension $`d\ge D`$ and a spanning, cosimple and reduced list $`U`$ of $`d+k`$ vectors in $`\mathbb Z^d`$ with the following property. Every finite spanning cosimple list of nonzero lattice vectors whose zonotope has a real translate inside $`Z[U]`$ is $`U`$ up to signs and order. In particular no translate of a strong lonely runner zonotope of dimension $`d`$ lies in $`Z[U]`$.
- `contained_eq_up_to_signs`: the classification for one box, under the arithmetic condition of Section 4.
- `U_dependence_iff`: the real dependences of $`U`$ are the values of linear forms on the box points, as in the written construction.
- `definitions_agree`: for $`d=36`$ the definitions are those of the older module.

**Differences from the written proof:** the box is not enlarged one coordinate at a time. One induction on the squared length writes $`x`$ as a sum of two shorter points in two ways (`exists_two_splits`, `F_vanish`). Section 4 uses Fermat numbers as pairwise coprime moduli instead of distinct odd primes. All half-sides are at least 4.

**Not formalized:** the fact that every lattice zonotope has a reduced generating list, so the theorems are stated for generating lists. Boxes with a half-side 3 other than 3 by 5 are not covered; the statement does not need them. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1b2ac3b81220af17a3e370984c2dbaa9916f8a0f/results/cosimple-zonotope-containment/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 25 seconds. The imports are narrow, not `import Mathlib`.
- All 12 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (145) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `check.py` and a kernel replay of the new module with its imports from this repository pass.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found no error in the statements or proofs. Its two remarks were about how the module header and the scope page describe one inequality, which is corrected. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `CosimpleZonotopeContainment` is the only module with zonotopes. Its lemmas on signed units and on families of triples are general | imported and not changed; definitions and width lemmas are restated for general dimension |
| Pinned Mathlib | cardinality of boxes, the Chinese remainder theorem, Fermat numbers, functionals that avoid finitely many zeros. No zonotopes | used |
| PaperLib | `Convex.zonotope` with basic facts and an Ehrhart file. Nothing on widths or cosimple lists | not needed |
| [CSLib Frontier](https://github.com/cslib-community/cslib-frontier) and [TauCeti](https://github.com/TauCetiProject/TauCeti) | the sunflower lemma of Erdős and Rado, a different statement | not used |
| Three public lonely runner repositories | nothing on zonotopes on their front pages | not used |
| OpenAI's collection, Lean Pool, the Prove2Me missions, GitHub repository search and web search, as far as the pages could be read | no Lean proof of the theorem | |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
