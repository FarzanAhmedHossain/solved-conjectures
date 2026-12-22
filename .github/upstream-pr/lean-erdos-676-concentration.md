## Summary

Completes the Lean formalization for [Erdős’s square-modulus density question](https://github.com/1337isnot1337/solved-conjectures/tree/1c89e082fa817b82afa03e3e64b2510eb4d776d7/results/erdos-676-square-density). The existing module proves the density criterion (Theorem 1). A new module proves the remaining numbered results, with no assumed theorem.

- `erdos676_concentration` (Theorem 2): the uniform bound for the number of $`n\le X`$ whose count of hitting bases differs from its mean $`M`$ by at least $`\eta M`$. The constant depends only on $`a_0`$; the proof gives $`8a_0+152`$.
- `erdos676_strong_law_profinite` (Corollary 3): for a random profinite integer, almost surely the count up to $`Y`$ is $`M_Y+O(\sqrt{M_Y}\,\log^{2+\varepsilon}(2+M_Y))`$, with one constant for all $`Y`$. `strong_law_uniformResidues` states it for any measure space with uniform consistent residues.
- `erdos676_metric` (Corollary 4): the same error term for the number of $`i\le N`$ with $`\{h_i^2x\}\lt\delta_i`$, for almost every real $`x`$, distinct positive integers $`h_i`$ in any order and real $`\delta_i\in[0,1]`$.

The random profinite integer is Haar measure on the compact group of consistent residue families. `ProfiniteInt.uniformResidues` proves that every residue is uniform, so its existence is not a hypothesis.

**Differences from the written proof:** the integral over thresholds is a dyadic sum. The maximal inequality is applied to integers up to $`X`$, and $`X`$ then tends to infinity, which gives the bound for exact residues. Real widths are approximated inside each finite estimate.

**Not formalized:** the description of a random profinite integer by independent uniform digits, and the comparison with the Duffin–Schaeffer route in the audit. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1c89e082fa817b82afa03e3e64b2510eb4d776d7/results/erdos-676-square-density/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 20 seconds. The imports are narrow, not `import Mathlib`.
- All 13 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (123) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `check.py` and a kernel replay of the new module with all its local imports pass.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found no defect in the code or the scope page, only the outdated status text that this PR updates. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `Erdos676SquareDensity`: counts for one base and for pairs, square-divisor loss, weight bounds | imported |
| Pinned Mathlib | Borel–Cantelli, Haar measure, congruence counts; no Rademacher–Menshov or Gál–Koksma theorem and no profinite integers | used |
| PaperLib | a quantitative Borel–Cantelli lemma by dyadic chaining, with a summable correlation hypothesis that does not hold here | not used |
| FLT project | profinite integers as consistent residues, without topology or measure | same idea, written again with Haar measure |
| Formal Conjectures, problem 676 | the version with prime bases, unproved; a different statement | not used |
| Public Lean work on Duffin–Schaeffer | counting theorems in dimension at least two, and unfinished blueprints | not used |
| TauCeti, OpenAI's collection, Lean Pool, GitHub repository search, web search, first page of the Prove2Me collection | nothing on these statements in the parts that could be read; several lists are cut off | |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
