## Summary

Partial Lean formalization of the [results on Erdős problem 158](results/erdos-158-two-representations/). Both main theorems are proved with no assumed theorem.

- `exists_two_representation_set`: there is a set $`A`$ of positive integers such that every integer has at most two representations $`a+b`$ with $`a\le b`$ in $`A`$, and a constant $`C`$ with $`x^{\sqrt6-2}\exp(-C\sqrt{\log x})\le A(x)\le x^{\sqrt6-2}`$ for all sufficiently large real $`x`$.
- `exists_two_representation_set_exponent`: the counting exponent as a limit.
- `Boxes.digit_restriction`: Theorem 1 of `boxes.md`, the bound on mutual information across digit cuts.
- `Boxes.exceptional_scales` and `Boxes.counterexample_digit_dependence`: its two consequences, including the condition on any set with $`A(x)\ge c\sqrt x`$.

**Differences from the written proof:**

- The digit shifts are linear modulo a prime, so there is no rounding.
- A nonzero integer minor bounds the loss where the two digit conditions are dependent.
- Mathlib's Chebyshev bound replaces the prime number theorem, with slightly different blocks of primes.

**Not formalized:** Theorem 2 of `boxes.md`, the box estimate in several coordinates, and the remark on sets that fill a fixed fraction of a product set. The square-root question of Erdős 158 remains open. See [FORMALIZATION.md](results/erdos-158-two-representations/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- All 6 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with two new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is outside the ranked README table, so no rank changes. CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `0ca80ff12b`. The local repository validators pass. `check_github_math.py` is left to CI. The other open Lean PRs (#2737, #2751) append to the same lists, so whichever merges later will need a refresh.
- An agent reviewed the formalization adversarially against the written proofs and found no defect. It read the statements, definitions and main steps, but not every line of the longer estimates. This is not independent human review.

## Search for existing Lean

The search was made before writing, except for the ingredients of `boxes.md`, which were searched afterwards.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package: Sidon sets, two-representation sets, discrete logarithms | Sidon-set modules for other problems | nothing reused |
| Shared package: lower bounds for primes, mixed-radix digits, entropy | several modules for other results | Mathlib used directly, or a short proof written here |
| Pinned Mathlib: Bertrand's postulate, `Chebyshev.pi_ge`, cyclic unit groups, infinite product measures, Borel–Cantelli | available | used |
| Pinned Mathlib: finite entropy, mutual information | no match | defined in the module |
| Web search: a Lean proof of this construction or of an infinite Sidon set of this kind | finite Sidon sets, and the open problem stated with `sorry` in Formal Conjectures | not applicable |
| [Solved by Cinna on Prove2Me](https://prove2.me/collections/solved-by-cinna?status=completed), all 130 completed missions, 22 December 2026 | none on this result | |

I did not search the other libraries in `docs/lean-sources.md`. No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no Lean proof of these results.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
