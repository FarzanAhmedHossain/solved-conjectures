## Summary

Completes the Lean proof of the answer to the [Ćurgus–Mascioni root-matching question](https://github.com/1337isnot1337/solved-conjectures/tree/f0e1fdd06233e1522bc1eabe91db7e3231e44d9e/results/curgus-mascioni-frechet). The nonuniqueness example was partly proved already. The new module proves all four parts for operators $`T=a_0+a_1D+\cdots+a_nD^n`$ with $`a_0\ne0`$, with no assumed theorem.

- `attainment`: the largest bottleneck distance between the roots of $`f`$ and of $`Tf`$, over $`1\le\deg f\le n`$, is attained.
- `loss_at_infinity`: for $`n\ge2`$ the supremum over polynomials of degree $`n`$ with root diameter at least $`R`$ tends, as $`R\to\infty`$, to the optimum over degrees 1 to $`n-1`$.
- `quadratic_nonuniqueness`: for $`T=I+\tfrac12D^2`$ the optimum is 1, and every $`X^2-w`$ with $`0\le w\le1`$ attains it.
- `cubic_example`: for the cubic operator of the source the optimum is 2. The extremizers are exactly $`c(X-b-1)^2(X-b+1)`$ with $`c\ne0`$.

The first statement is the [Prove2Me mission goal](https://github.com/1337isnot1337/solved-conjectures/blob/f0e1fdd06233e1522bc1eabe91db7e3231e44d9e/integrations/prove2me/missions/curgus-mascioni-frechet/goal.lean) and the others are the companion statements in the same folder. I checked separately that the module proves all four with the mission's own definitions. `maxShift_isGreatest` and `bottleneck_le_iff` show that the supremum and the infimum in the definitions are a maximum and a minimum over bijections.

**Differences from the written proof:** limits are taken along an ultrafilter instead of subsequences, and Rouché's theorem is not used. `limit_eq` recovers the roots of a coefficientwise limit by dividing each linear factor whose root tends to infinity by minus that root.

**Not formalized:** formula (1) of the written proof as one limit statement (its two halves are `exists_matching` and `cluster_le`), the cubic lemma for a general constant, and the remark on maximizing sequences. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f0e1fdd06233e1522bc1eabe91db7e3231e44d9e/results/curgus-mascioni-frechet/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 15 seconds. The imports are narrow, not `import Mathlib`.
- All 12 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (285) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. A kernel replay of the new module with its local imports passes.
- An agent reviewed the formalization adversarially against the written proof and checked the definitions, hypotheses and statements. It found three wording issues in the documentation, now corrected, and none in the code. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `CurgusMascioniQuadratic` has the quadratic example for its own definitions | imported |
| `research` branch | `CurgusMascioniCluster`, `CurgusMascioniLocalPolynomial` and `CurgusMascioniMatchingCut`, partial steps toward attainment, last changed on 25 November | limit and product lemmas of `CurgusMascioniLocalPolynomial` adapted, with credit on the scope page |
| Pinned Mathlib | ultrafilters and basic root lemmas, no Rouché or Hurwitz theorem | used |
| [TauCeti](https://github.com/TauCetiProject/TauCeti) | continuity of roots at fixed degree and Hurwitz's theorem, for another Lean version | not copied; a direct limit argument is used |
| Prove2Me mission page | the goal is open, no submission shown | its statements are restated and proved |
| PaperLib, OpenAI's collection, CSLib Frontier, Lean Pool, GitHub repository search, web search | nothing found; several of these pages show only part of their lists | |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
