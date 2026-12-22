## Summary

Proves [Conjecture 1.3 of Filipin, Fujita and Jurasić](https://github.com/1337isnot1337/solved-conjectures/tree/53bd93f7923bea33d0d2a90710ae10dee740669f/results/filipin-fujita-jurasic-triangular-dn-quadruples) in Lean, with no assumed theorem. The entry had no Lean work before.

`prime_obstruction`: let $`k`$ be an odd positive integer, let $`p=4k-1`$ or $`p=4k+1`$ be prime, and put $`n=(p^2-1)/8`$. Then no triangular $`D(n)`$-quadruple contains both $`n`$ and $`2n`$. Such a quadruple is a set of four positive integers for which $`ab+n`$ is a triangular number for any two distinct elements $`a,b`$.

The proof keeps the plan of the written one:

- `pellSolution_of_quadruple`: a quadruple gives a solution of the Pell system.
- `rickert_gap`: an explicit simultaneous Padé–Rickert bound, by partial fractions instead of contour integrals.
- `no_large`: five linear forms and the strong divisibility of Pell numbers exclude indices from 5 on.
- `no_small`: the indices 1 to 4 are finite checks in the kernel, by `decide +kernel`. They do not use `verify.py`.

The official goal `Prove2MeTriangularPairs.prime_obstruction` follows from this theorem in a scratch file, with its statement and definition unchanged.

**Not formalized:** the supplement on composite parameters. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/53bd93f7923bea33d0d2a90710ae10dee740669f/results/filipin-fujita-jurasic-triangular-dn-quadruples/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about five minutes. The imports are narrow, not `import Mathlib`.
- All 9 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with fourteen new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (192) and changes from ⬜ to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `28328e8583`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. A kernel replay of the new modules passes, and so do `verify.py` and `check_inert.py`.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found four inexact sentences in the scope page and a docstring, which are corrected, and no defect in the code. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | Pell numbers in `CKZPell`, with one unrelated identity | not used |
| Pinned Mathlib | Pell equations, squares modulo a prime, gcd law for Fibonacci numbers; no Padé or Rickert bound seen | general lemmas imported, the Pell recursion and its gcd law are proved here |
| TauCeti | strong divisibility for Lucas sequences | not copied |
| PaperLib | tuples defined by squares, Padé approximants to one square root | different statements, not used |
| Other public Lean libraries (only partly readable), web search | no work on triangular quadruples or simultaneous approximation of this kind | |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this theorem.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
