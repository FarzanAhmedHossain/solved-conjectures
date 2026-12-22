## Summary

Completes the Lean verification of [Sagan and Wilson's plactic coefficient-mode conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/b10147f4bdfeb159f495aa8227182f0b565807c2/results/sagan-wilson-plactic-mode). The counterexample at length ten was already proved. This PR proves the asymptotic theorem, with no assumed fact about the plactic monoid.

- `every_mode_limit`: every mode $`u_n`$ of the coefficients $`a_{n,k}`$ and every mode $`v_n`$ of the numbers $`b_{n,k}`$ of packed centralizer words satisfies $`u_n/n,\ v_n/n\to1/(2\log2)`$. This is the [Prove2Me mission goal](https://github.com/1337isnot1337/solved-conjectures/blob/b10147f4bdfeb159f495aa8227182f0b565807c2/integrations/prove2me/missions/sagan-wilson-plactic-mode/goal.lean). I checked separately that the theorem proves it with the mission's own definitions.
- `isCoefficientRow_iff` and `coefficient_mode_limit`: for $`n\ge2`$ the recurrence row is the only solution of the source's defining equation, and the limit holds for that row.
- `eventually_not_mode_at_half`: Conjecture 7.3(d), which puts a maximum at $`\lceil n/2\rceil`$, fails for all sufficiently large $`n`$. No explicit threshold is given.

**Differences from the written proof:** the facts cited from Sagan and Zhao are proved in the form needed. A bijection on the first letter gives $`0\le a_{n,k}\le b_{n,k}`$ in place of the cited positivity theorem. A recurrence for packed words with bounded multiplicities replaces the singularity analysis, and the number of appended ones has order $`\sqrt n`$ instead of $`n^{2/3}`$. The upper bound is $`b_{n,k}\le n!\,z^{-n}(e^z-1)^k`$ for every $`z\gt0`$.

**Not proved:** strict positivity of the coefficients, the log-concavity clause 7.3(c), and the equivalence of the insertion-tableau definition used at length ten with the Knuth relations used here. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/b10147f4bdfeb159f495aa8227182f0b565807c2/results/sagan-wilson-plactic-mode/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 15 seconds. The imports are narrow, not `import Mathlib`.
- All 10 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (270) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `check.py`, `check_tableaux.py` and a kernel replay of the new module with its local imports pass.
- An agent reviewed the formalization adversarially against the written proof and read the statements and most of the proofs of the main steps. It found no issues in the module or the scope page. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `SaganWilsonPlacticStability` has the Knuth invariants and column insertion | imported |
| Pinned Mathlib | Stirling numbers and binomial bounds, no plactic monoid | used |
| [Formal papers 2024](https://github.com/google-deepmind/formal-papers-2024), arXiv 2410.20460 | the subsequence criterion for commuting with 1. The binomial expansion is a statement only | cited, not copied |
| [Formal papers 2025](https://github.com/google-deepmind/formal-papers-2025), arXiv 2512.21401 | the binomial expansion, the packed-word formula and positivity. Nothing on modes | cited, not copied |
| PaperLib, TauCeti and CSLib Frontier, as far as the folder pages could be read | Greene's theorem, the criterion again, counts of surjections. No growth bound for packed words with this condition | not used |
| OpenAI's collection, Lean Pool, Prove2Me collection, web search | nothing found; several of these pages show only part of their lists | |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this theorem.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
