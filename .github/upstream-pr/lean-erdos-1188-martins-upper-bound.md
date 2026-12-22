## Summary

Completes the Lean proof of the [sharp constants for minimal covering systems with distinct moduli](https://github.com/1337isnot1337/solved-conjectures/tree/008a1e48606a89fd39baa4c22cd14b9901707423/results/erdos-1188-covering-systems), which answer [Martins's Question 6.7](https://zenodo.org/records/23427851). The new lower bounds were already in Lean. Both limits still assumed Martins's published upper bounds as a hypothesis, and the new module proves them.

$`F(x)`$ is the number of minimal covering systems with distinct moduli in $`[2,x]`$, counted with their residues, and $`k(x)`$ is their largest number of classes.

- `limits`: $`\log F(x)/(x\log x)`$ and $`k(x)/x`$ both tend to $`1-\log2`$, with no hypothesis. `tendsto_log_F` and `tendsto_k` state the two limits separately.
- `k_le_explicit` and `log_F_le_explicit`: for every integer $`x\ge2`$, $`k(x)\le(1-\log2)x+24x/\log x`$ and $`\log F(x)\le(1-\log2)x\log x+25x`$.
- `prime_le_card_multiples` and `prime_sq_le`: if a prime $`p`$ divides a modulus of a minimal covering system, then at least $`p`$ of the moduli are multiples of $`p`$, so $`p^2\le x`$. This is Martins's argument.
- `card_eligible_le`: at most $`(1-\log2)x+24x/\log x`$ integers in $`[2,x]`$ have all prime factors $`p`$ with $`p^2\le x`$. The proof uses `tail_bound_lower`, a lower Mertens estimate for the sum of $`1/p`$ over $`Z\lt p\le x`$, and Mathlib's Chebyshev bound.
- `proportion_omitting_le`: the first consequence in Section 7 of the written proof. For every real $`\varepsilon`$ and every $`\delta\gt0`$, for large $`x`$ at most a proportion $`\exp((-\varepsilon+\delta)x\log x)`$ of these systems omit at least $`\varepsilon x`$ of the eligible moduli.

**Not formalized:** the second consequence in Section 7, on prescribing subsets of a large set of moduli. Only its upper half, $`\log_2H(x)\le(1-\log2+o(1))x`$ for the number $`H(x)`$ of different sets of moduli, is proved (`logb_H_le`). The finite example in `check.py` is a diagnostic. The status is full because both limits of the theorem are proved, and the scope page and the landing page name this gap. The header of the older module `Erdos1188CoveringSystems.lean` still says that Martins's upper bounds are not formalized there. I left it as it is because a change to an existing module makes CI check the whole Lean package. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/008a1e48606a89fd39baa4c22cd14b9901707423/results/erdos-1188-covering-systems/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 15 seconds. The imports are narrow, not `import Mathlib`.
- All 14 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (124) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. `check_github_math.py` is left to CI. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `check.py` and a kernel replay of the new module with its imports from this repository pass.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found no error in the statements or proofs. Its remarks were about wording on the scope page, which is corrected. The page now also says that $`x`$ is a natural number in Lean and that the limits over real $`x`$ follow. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `Erdos1188CoveringSystems` has the definitions, the lower bounds, the upper Mertens estimates and the theorem that assumes the upper bounds. No bound with the constant $`1-\log2`$ from above | imported, not changed |
| Pinned Mathlib | no Mertens theorem, Dickman function or covering systems. It has `Chebyshev.pi_le_log4_mul_div` | used |
| [JSP-000993 formalization](https://github.com/Drag0ndddd1118/jsp-000993-formalization) at `ce96df435` | the finite facts, for systems given as finite sets of pairs: at least $`p`$ moduli are multiples of $`p`$, $`p^2\le x`$ and a product bound for $`F(x)`$. Its bound for $`\log F(x)`$ is $`x\log(x+1)`$, without the constant $`1-\log2`$ | not copied. The finite facts are proved again for the definitions used here, and the scope page credits that project as the earlier formalization |
| [Star Fleet's proof](https://github.com/williamjblair/lean-proofs/blob/4f915a323443bfb1709a6805a013812016dca88a/starfleet/erdos-1188/Research/SparseAsymptotic.lean) | the weaker limit of $`\log\log F(x)/\log x`$ | not used |
| [PaperLib](https://github.com/google-deepmind/formal-papers), [TauCeti](https://github.com/TauCetiProject/TauCeti) and [PrimeNumberTheoremAnd](https://github.com/AlexKontorovich/PrimeNumberTheoremAnd) | the density of $`\sqrt x`$-smooth integers through the Dickman function, and Mertens estimates with explicit errors | not copied, since the inequality needed here is short from the lemmas already in the package |
| OpenAI's collection, Lean Pool, CSLib Frontier, the Prove2Me missions, GitHub repository search and web search, as far as the pages could be read | no Lean proof with the constant $`1-\log2`$ | |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
