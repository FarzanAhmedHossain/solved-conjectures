## Summary

Proves [Dukes's parity conjectures for signed involutions](https://github.com/1337isnot1337/solved-conjectures/tree/9a7884d2ff19e2b5803349d50bb32837fedf793b/results/dukes-signed-involutions), Conjecture 4.1(iv) and (v), in Lean with no assumed theorem. The entry had no Lean work before.

For every $`n\ge4`$ and all $`p,q\in\{0,1\}`$, `both_parities` shows that the number of signed involutions of rank $`n`$ with number of negative entries congruent to $`p`$ modulo two and type D length $`2j+q`$ is weakly unimodal in $`j`$.

- For $`4\le n\le160`$ the kernel evaluates the generating polynomials, with each row packed into one natural number.
- For $`n\ge161`$ a Fourier estimate is proved analytically. The written estimate starts much higher, so the constants and several bounds differ from the written proof.

The official goal of the Prove2Me mission `dukes-signed-involutions` follows from this theorem in a scratch file.

**Not formalized:** the statements about ordinary type B length. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9a7884d2ff19e2b5803349d50bb32837fedf793b/results/dukes-signed-involutions/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about two and a half minutes. The imports are narrow, not `import Mathlib`.
- All 6 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with new Lean files only. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (188) and changes from ⬜ to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `771568fb60`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. A kernel replay of the new module passes.
- An agent reviewed the formalization adversarially against the written proof and compared the definitions with the source paper and recompiled every file. It found no defect in the theorem or its definitions; its wording notes are fixed. This is not independent human review.

## Search for existing Lean

Made before writing. Coverage of the external libraries was incomplete.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | only the unrelated `DukesRevstack` modules | nothing reused |
| Pinned Mathlib | no counting or unimodality result for signed involutions seen | definitions taken from the mission goal |
| Web search | the source papers, no Lean proof | written here |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this theorem.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
