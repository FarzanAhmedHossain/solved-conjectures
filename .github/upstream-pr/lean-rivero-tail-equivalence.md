## Summary

Disproves [Rivero's tail-equivalence conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/6520012dac663686f43f0b95268d6f29c12eaef4/results/rivero-tail-equivalence) in Lean, with no assumed theorem. The entry had no Lean work before.

For a Lévy process $`X`$ drifting to minus infinity put

```math
R(x)=\frac{\mathbb P\left(\int_0^\infty e^{X_s}\,ds\gt e^x\right)}{\mathbb P\left(\sup_{s\gt 0}X_s\gt x\right)}.
```

- `separated_limits`: there is such a process, which exceeds every level with positive probability, for which $`R(2^{n^2}-1)`$ has a limit below 13 and $`R(2^{n^2}+1)`$ a limit above 131.
- `separated_limits_nonarithmetic` and `ratio_not_convergent`: the process is nonarithmetic, and $`R`$ has no finite limit.

**The Lean process differs from the written one.** It is compound Poisson with jumps $`2^{k^2}`$ and $`-32\sqrt2`$. It has no Brownian part, and its jump law is discrete. Its positive jumps are unbounded by construction, although this is not a clause of the theorems. The tail limit is proved for this process by the method of Sections 2 and 3 of the written proof.

The official goal `Prove2MeRiveroOscillation.separated_limits` follows from this theorem in a scratch file.

**Not formalized:** the written process with Brownian noise and a smooth jump density, the family for all $`d\ge8`$, and the general two-sided bound of `comparison.md`. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/6520012dac663686f43f0b95268d6f29c12eaef4/results/rivero-tail-equivalence/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 40 seconds. The imports are narrow, not `import Mathlib`.
- All 5 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with six new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (115) and changes from ⬜ to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `28328e8583`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. A kernel replay of the new modules passes, and so does `check.py`.
- An agent reviewed the formalization adversarially against the written proof and read the main statements, definitions and two submodules in full, leaving the other internal proofs to the compiler. It found two inexact points on the scope page and an outdated sentence on the result page, which are corrected, and no defect in the code. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects. Coverage of the external libraries was incomplete.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `AristaRiveroUniqueness` has a Lévy process definition with time in the nonnegative reals | not imported: the goal needs increments proved from a construction, with real time |
| Pinned Mathlib | product measures, exponential laws; no compound Poisson or Lévy process seen | imported |
| PaperLib and TauCeti | compound Poisson and renewal constructions (Apache 2.0) | not used, no code copied |
| CSLib Frontier, the OpenAI catalogue, web and GitHub search (partial) | no proof of the conjecture or its failure | |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this theorem.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
