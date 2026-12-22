## Summary

Proves the [Bell–Skandera conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/7d4e9871c40829aad7f457a2b312de08907efb6b/results/bell-skandera) in Lean, in every degree and with no assumed theorem. The entry had no Lean work before.

- `bell_skandera`: if a polynomial has natural number coefficients, constant term one and only real zeros, there is a finite simplicial complex with exactly as many faces of each cardinality $`j`$ as the coefficient of degree $`j`$. This includes the empty face.

I checked separately that this theorem proves the [Prove2Me mission goal](https://github.com/1337isnot1337/solved-conjectures/blob/7d4e9871c40829aad7f457a2b312de08907efb6b/integrations/prove2me/missions/bell-skandera/goal.lean).

**The inputs that the written proof quotes:**

- *Kruskal–Katona:* the sufficiency of the inequalities at adjacent ranks is proved from Mathlib's colex theorem.
- *Smyth's trace bound:* proved with $`87/50`$ in place of $`7/4`$ for irreducible polynomials of degree at least four. An auxiliary function with ten integer polynomials and an interval check in the kernel replace the citation.
- *Shing–Xie:* replaced by bounds with a different proof, which are weaker from $`p=4`$ on.
- *The terminal shadow bound:* not needed.

**Other differences:** a finite check of 36 ranges for the ratio of consecutive normalized coefficients replaces the interpolation and the table of 18 pairs. It runs in the kernel with `decide +kernel`. The reduction to irreducible factors, the rounding inequality and the two resultants follow the written proof.

**Not formalized:** the equivalent Mu–Welker inequalities in the last section of the written proof. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/7d4e9871c40829aad7f457a2b312de08907efb6b/results/bell-skandera/FORMALIZATION.md).

## Checks

- `lake build` of the new modules succeeds under the default lakefile (`-M4500`) in about two minutes. The imports are narrow, not `import Mathlib`.
- All 14 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with 18 new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (68) and changes from ⬜ to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `745d4ec728`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on all changed pages except the root README. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `check_constants.py` and a kernel replay of the new modules with all their local imports pass.
- An agent reviewed the formalization adversarially against the written proof, recompiled every file and followed the case split. It found three inexact descriptions in comments and on the scope page, which are corrected, and no defect in the code. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Pinned Mathlib | `Finset.kruskal_katona`, colex segments, resultants, Gauss's lemma | imported |
| PaperLib | the auxiliary function method for traces of totally positive integers, with a constant below the one needed | method only, no code copied |
| RealRooted (P. Alexandersson) | Newton's and Maclaurin's inequalities | not used. Newton's inequalities are proved here from Rolle's theorem |
| A public Kruskal–Katona repository | a cascade lemma that contains `sorry` | not used |
| Shared package, other public Lean libraries, web search | no proof of the conjecture | |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this theorem.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
