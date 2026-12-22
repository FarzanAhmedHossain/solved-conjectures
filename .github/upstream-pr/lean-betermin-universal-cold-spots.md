## Summary

Adds a complete Lean proof of [Bétermin's FCC/BCC cold-spot conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/d01c4df8b91eace9681efd61ddbc1a09e5410100/results/betermin-fcc-bcc-cold-spots), in the generality of the written result: the checkerboard lattices $`D_n`$ and their duals $`D_n^*`$ in every dimension $`n\ge3`$.

- `universal_cold_spots`: for every scale $`\alpha\gt0`$, the points $`z`$ minimizing $`\sum_{v\in L}e^{-\alpha\|v-z\|^2}`$ are exactly the points at maximal distance from $`L`$, for $`L=D_n`$ and $`L=D_n^*`$. In dimension three these lattices are FCC and BCC. This is the [Prove2Me mission goal](https://github.com/1337isnot1337/solved-conjectures/blob/d01c4df8b91eace9681efd61ddbc1a09e5410100/integrations/prove2me/missions/betermin-fcc-bcc-cold-spots/goal.lean), and I checked separately that the theorem proves it with the mission's own definitions.
- `coldSpot_checkerboard_three`, `_four`, `_ge_five` and `coldSpot_dualCheckerboard_even`, `_odd`: the explicit lists of the minimizers. For BCC, exactly one coordinate is in $`\tfrac14+\tfrac12\mathbb Z`$, one is an integer and one is half an odd integer.
- `mem_dualCheckerboard_iff`: the set used for $`D_n^*`$ is the dual lattice of $`D_n`$.

**Credit:** Yu Li and Qihang Wang proved the case of $`D_n`$ with $`n\ge4`$ earlier ([doi:10.5281/zenodo.23567522](https://doi.org/10.5281/zenodo.23567522)). The module header, the scope page and HISTORY say so. The Lean proof does not use their text.

**Differences from the written proof:** the product formula for the one-dimensional Gaussian sum comes from a finite Jacobi triple product and dominated convergence. For $`D_n^*`$ no concavity argument is needed: with $`x_i=\cos2\pi z_i`$ each factor satisfies $`(1+bx)(1+by)=1+b(x+y)+b^2xy`$, so moving two values in $`(-1,1)`$ apart with fixed sum lowers both products in the Gaussian sum. For $`D_n`$ the quartic identity comes from rotating pairs of summation indices, and the Cauchy–Schwarz inequality replaces Hölder's inequality with $`n`$ factors.

**Not formalized:** the remarks in Section 3 of the written proof, namely the scaling to covolume one, the correction of the printed BCC representative and the extension to mixtures of Gaussians. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/d01c4df8b91eace9681efd61ddbc1a09e5410100/results/betermin-fcc-bcc-cold-spots/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about one minute. The imports are narrow, not `import Mathlib`.
- All 11 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (144) and changes from ⬜ to ✅. Its status row in `docs/lean-status.md` (moved from `docs/lean-status-written.md`), CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `verify.py` and a kernel replay of the new module pass.
- An agent reviewed the formalization adversarially against the written proof and read the statements, definitions and main one-variable proofs, relying on the kernel check for the rest. It found no issues. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | nothing on cold spots or theta functions. `GawronUlasPartitionSeries` has a private lemma that a sum over tuples of a product is the product of the sums | that lemma is restated with credit |
| Pinned Mathlib | Poisson summation for shifted Gaussian sums (`HurwitzZeta.evenKernel_functional_equation`), no Jacobi triple product by name | used |
| [TauCeti](https://github.com/TauCetiProject/TauCeti) and lean-DLMF | the Jacobi triple product and theta products, for other Lean versions | not used; a finite form is proved directly |
| [Folkerts, cold spots of E8 and related lattices](https://github.com/caiusdfolkerts/research/tree/9fcbca1143471e6e25c337def9897b58377e0b4c/cold_spots) | Lean for other lattices, not $`D_n`$ or $`D_n^*`$ according to its description. The proof files were not opened | not used |
| Li and Wang, [Zenodo record](https://doi.org/10.5281/zenodo.23567522) | a PDF and a source archive for $`D_n`$, $`n\ge4`$. The page mentions no Lean. The archive was not opened | credited as above |
| Prove2Me mission page | open, no proof shown | its goal is restated and proved |
| PaperLib, OpenAI's collection, Lean Pool and web search, as far as the pages could be read | no Lean proof of the theorem | |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
