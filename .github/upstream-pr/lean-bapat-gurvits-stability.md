## Summary

Proves [the dimension-free stability bound for mixed discriminants](https://github.com/1337isnot1337/solved-conjectures/tree/85b98405b45e888d0eadd2a4665f6b8da6c26c52/results/bapat-gurvits-stability) in Lean, with the constant 1/50 and no assumed theorem. This answers Eriksson's question. The entry had no Lean work before.

- `exponential_bound`: let $`A_1,\ldots,A_n`$ be complex positive semidefinite matrices of order $`n\ge2`$ with trace one and sum $`I`$. Their mixed discriminant is real and at least $`\frac{n!}{n^n}\exp(V/50)`$, where $`V=\sum_i\|A_i-I/n\|_F^2`$. The matrices may be singular and need not commute.
- `permanent_bound`: the corresponding bound for the permanent of a doubly stochastic matrix.

The written proof quotes the ternary Lax theorem (Helton–Vinnikov, Lewis–Parrilo–Ramana) for determinantal representations. The Lean proof does not use it. It proves instead that the sum of a convex function over the roots of a stable form in one coordinate direction is convex along segments of the orthant (`TPos.sum_rts_le`). This gives the elimination inequality (`step`) with slightly different constants, and the capacity induction then follows the written plan (`capacity`, `compare_diag`).

The official goal `Prove2MeBapatGurvits.exponential_bound` follows from this theorem in a scratch file. The definition there names the coefficient function in its older argument order, which I adapted to the pinned Mathlib.

**Not formalized:** the general bound (1) of the written proof, for balanced real stable polynomials with nonnegative coefficients. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/85b98405b45e888d0eadd2a4665f6b8da6c26c52/results/bapat-gurvits-stability/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about a minute and a half. The imports are narrow, not `import Mathlib`.
- All 8 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with eleven new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (114) and changes from ⬜ to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `28328e8583`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. A kernel replay of the new modules passes, and so does `check_stability.py`.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found one inexact docstring and outdated sentences on the result pages, which are corrected, and no defect in the code. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `QuantumSchrijver` defines the same mixed discriminant; its general lower bounds are conditional | not imported, the few facts needed are proved directly |
| Pinned Mathlib | no mixed discriminants, stable polynomials or van der Waerden bound seen | general matrix and polynomial lemmas imported |
| PerAlexandersson/RealRooted | Gurvits's capacity inequality without a variance term, stability of determinants, no proof of the ternary Lax theorem | nothing copied |
| nimaanari/formalization-beyond-bethe (README) | a different permanent inequality | not used |
| Other public Lean libraries (only partly readable), web search | no proof of this bound | |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this theorem.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
