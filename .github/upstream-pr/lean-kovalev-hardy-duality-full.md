## Summary

Completes the Lean disproof of [Kovalev's Conjecture 6.1](https://github.com/1337isnot1337/solved-conjectures/tree/a09c59d2c725b7cc73ae64009b4318fb0e6e024e/results/kovalev-hardy-duality) on Hardy-type norms of matrices. The older modules check estimates of the written proof. The new module proves the result itself, with no hypothesis beyond the bound on the order.

- `uniform_diagonal_violation`: for every $`n\ge500001`$ there is a positive diagonal matrix $`A`$ of order $`n`$ with $`\|A\|_{H^1_*}\lt c_n\|A\|_{H^4}`$. This is the [Prove2Me mission goal](https://github.com/1337isnot1337/solved-conjectures/blob/a09c59d2c725b7cc73ae64009b4318fb0e6e024e/integrations/prove2me/missions/kovalev-hardy-duality/goal.lean), and I checked separately that the theorem proves it with the mission's own definitions.
- `uniform_diagonal_violation_sphere`: the same with the norms defined as in the source, through the uniform probability measure on the unit sphere. `sphereHardy_eq` and `sphereDual_eq` prove that the two definitions agree.
- `diagonal_violation` and `diagonal_violation_sphere`: both statements already for $`n\ge1001`$.
- `conjecture_false`: the two inequalities of the conjecture do not both hold for every $`n\gt2`$ and every real matrix.
- `isLUB_dualHone` and `isLUB_sphereDual`: the suprema that define the dual norms are finite.

**Differences from the written proof:** the reduction to a fourth moment is the same, but the family of matrices is different. The supporting vector field is $`(Z_0,\delta Y/\lvert Y\rvert)/\sqrt{Z_0^2+\delta^2}`$ with $`\delta=4/27`$, where $`Y`$ consists of the other coordinates of the Gaussian vector $`Z`$. Its expectations are exact products, so Jensen's inequality is not needed. Two comparisons of derivatives replace the modified Bessel functions.

**Not formalized:** the written family with $`c=1/40`$ and its Bessel estimates. The upper inequality of the conjecture stays undecided, as in the written proof. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a09c59d2c725b7cc73ae64009b4318fb0e6e024e/results/kovalev-hardy-duality/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 15 seconds. The imports are narrow, not `import Mathlib`.
- All 12 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (219) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `verify.py`, `review_constants.py` and a kernel replay of the new module with its imports from this repository pass.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found no issues. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `KovalevHardySeparation` has the fourth-moment algebra and the last comparison under hypotheses. Nothing on the direction of a Gaussian vector | imported and not changed |
| Pinned Mathlib | Gaussian product measures, polar coordinates (`Measure.toSphere`), Gamma integrals, bounds for Euler's constant. No independence of length and direction and no modified Bessel functions | used; the proof of `integral_fun_norm_addHaar` is adapted |
| [TauCeti](https://github.com/TauCetiProject/TauCeti) | the law of the length of a Gaussian vector, and an exponential integral. A folder on the uniform law on the sphere was seen by name only | not needed |
| [CSLib Frontier](https://github.com/cslib-community/cslib-frontier) and PaperLib | a planar Gaussian file, and folders on Bessel functions that were not opened | not used |
| OpenAI's collection, the Prove2Me missions, GitHub repository search and web search, as far as the pages could be read | no Lean proof of the result; the mission is stated without a proof | its goal is restated and proved |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
